package com.ecommerce.platform.service;

import com.ecommerce.platform.configuration.VNPAYConfig;
import com.ecommerce.platform.dto.request.PaymentCreateRequest;
import com.ecommerce.platform.dto.request.PaymentGatewayRequest;
import com.ecommerce.platform.dto.request.PaymentWebhookRequest;
import com.ecommerce.platform.dto.response.PaymentGatewayResult;
import com.ecommerce.platform.dto.response.PaymentResponse;
import com.ecommerce.platform.dto.response.VnpayIpnResponse;
import com.ecommerce.platform.entity.Order;
import com.ecommerce.platform.entity.Payment;
import com.ecommerce.platform.entity.PaymentEvent;
import com.ecommerce.platform.enums.OrderStatus;
import com.ecommerce.platform.enums.PaymentProvider;
import com.ecommerce.platform.enums.PaymentStatus;
import com.ecommerce.platform.exception.AppException;
import com.ecommerce.platform.exception.ErrorCode;
import com.ecommerce.platform.repository.OrderRepository;
import com.ecommerce.platform.repository.PaymentEventRepository;
import com.ecommerce.platform.repository.PaymentRepository;
import com.ecommerce.platform.service.gateway.PaymentGateway;
import com.ecommerce.platform.service.gateway.PaymentGatewayFactory;
import jakarta.transaction.Transactional;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Map;
import java.util.TimeZone;

@Service
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
@Slf4j
public class PaymentService {
    PaymentRepository paymentRepository;
    MappingService mappingService;
    OrderRepository orderRepository;
    PaymentEventRepository paymentEventRepository;
    PaymentGatewayFactory paymentGatewayFactory;
    VnpayGatewayService vnpayGatewayService;
    VNPAYConfig vnPayConfig;

    private void validateCreatePaymentKey(PaymentCreateRequest paymentCreateRequest, String idempotencyKey) {
        if (paymentCreateRequest == null
                || !StringUtils.hasText(paymentCreateRequest.getOrderId())
                || paymentCreateRequest.getProvider() == null) {
            throw new AppException(ErrorCode.PAYMENT_REQUEST_INVALID);
        }
        if (!StringUtils.hasText(idempotencyKey)) {
            throw new AppException(ErrorCode.PAYMENT_IDEMPOTENCY_KEY_REQUIRED);
        }
        if (!StringUtils.hasText(paymentCreateRequest.getReturnUrl())) {
            throw new AppException(ErrorCode.PAYMENT_REQUEST_INVALID);
        }
    }

    @Transactional
    public PaymentResponse createPayment(PaymentCreateRequest paymentCreateRequest, String idempotencyKey) {
        validateCreatePaymentKey(paymentCreateRequest, idempotencyKey);

        var existingPayment = paymentRepository.findByIdempotencyKey(idempotencyKey);
        if (existingPayment.isPresent()) {
            return mappingService.toResponse(existingPayment.get(), buildRedirectUrl(existingPayment.get()));
        }

        Order order = orderRepository.findById(paymentCreateRequest.getOrderId())
                .orElseThrow(() -> new AppException(ErrorCode.ORDER_NOT_FOUND));

        Payment payment = Payment.builder()
                .order(order)
                .idempotencyKey(idempotencyKey)
                .provider(paymentCreateRequest.getProvider())
                .amount(order.getTotalPrice())
                .currency("VND")
                .status(PaymentStatus.PENDING)
                .build();

        paymentRepository.save(payment);

        PaymentGatewayRequest paymentGatewayRequest = PaymentGatewayRequest.builder()
                .order(order)
                .requestId(idempotencyKey)
                .returnUrl(paymentCreateRequest.getReturnUrl())
                .orderInfo(StringUtils.hasText(paymentCreateRequest.getOrderInfo())
                        ? paymentCreateRequest.getOrderInfo()
                        : paymentCreateRequest.getOrderId())
                .bankCode(paymentCreateRequest.getBankCode())
                .clientIp(paymentCreateRequest.getClientIp())
                .build();

        PaymentGateway paymentGateway = paymentGatewayFactory.getGateway(payment.getProvider());
        PaymentGatewayResult paymentGatewayResult = paymentGateway.createPaymentLink(paymentGatewayRequest);

        payment.setProviderPaymentIntentId(paymentGatewayResult.getRequestId());
        payment.setProviderTransactionId(paymentGatewayResult.getProviderTransactionId());
        paymentRepository.save(payment);

        return mappingService.toResponse(payment, paymentGatewayResult.getPaymentUrl());
    }

    public PaymentResponse getPayment(String paymentId) {
        Payment payment = paymentRepository.findById(paymentId)
                .orElseThrow(() -> new AppException(ErrorCode.PAYMENT_NOT_FOUND));
        return mappingService.toResponse(payment, buildRedirectUrl(payment));
    }

    @Transactional
    public PaymentResponse handleWebhook(PaymentProvider provider, PaymentWebhookRequest request) {
        if (request == null || !StringUtils.hasText(request.getPaymentId())
                || !StringUtils.hasText(request.getProviderEventId())
                || !StringUtils.hasText(request.getEventType())) {
            throw new AppException(ErrorCode.PAYMENT_REQUEST_INVALID);
        }

        if (paymentEventRepository.existsByProviderAndProviderEventId(provider.name(), request.getProviderEventId())) {
            Payment duplicated = paymentRepository.findById(request.getPaymentId())
                    .orElseThrow(() -> new AppException(ErrorCode.PAYMENT_NOT_FOUND));
            return mappingService.toResponse(duplicated, buildRedirectUrl(duplicated));
        }

        Payment payment = paymentRepository.findByIdForUpdate(request.getPaymentId())
                .orElseThrow(() -> new AppException(ErrorCode.PAYMENT_NOT_FOUND));

        if (request.getStatus() != null && payment.getStatus() != PaymentStatus.SUCCESS) {
            payment.setStatus(request.getStatus());
            payment.setProviderTransactionId(request.getProviderTransactionId());
            payment.setProviderPaymentIntentId(request.getProviderPaymentIntentId());
            payment.setFailureCode(request.getFailureCode());
            payment.setFailureMessage(request.getFailureMessage());

            if (request.getStatus() == PaymentStatus.SUCCESS) {
                payment.getOrder().setOrderStatus(OrderStatus.CONFIRMED);
            }
        }

        paymentRepository.save(payment);
        paymentEventRepository.save(PaymentEvent.builder()
                .payment(payment)
                .provider(provider.name())
                .eventType(request.getEventType())
                .providerEventId(request.getProviderEventId())
                .signatureValid(true)
                .payloadJson(StringUtils.hasText(request.getPayloadJson()) ? request.getPayloadJson() : "{}")
                .processResult("PROCESSED")
                .build());

        return mappingService.toResponse(payment, buildRedirectUrl(payment));
    }

    @Transactional
    public VnpayIpnResponse handleVnpayIpn(Map<String, String> ipnParams) {
        if (!vnpayGatewayService.verifyCallbackSignature(ipnParams)) {
            return new VnpayIpnResponse("97", "Invalid Checksum");
        }

        String txnRef = ipnParams.get("vnp_TxnRef");
        Payment payment = paymentRepository.findByIdempotencyKey(txnRef).orElse(null);
        if (payment == null) return new VnpayIpnResponse("01", "Order not Found");

        long callbackAmount = Long.parseLong(ipnParams.getOrDefault("vnp_Amount", "0"));
        long expectedAmount = payment.getAmount().longValue() * 100;
        if (callbackAmount != expectedAmount) return new VnpayIpnResponse("04", "Invalid Amount");
        if (payment.getStatus() == PaymentStatus.SUCCESS) return new VnpayIpnResponse("02", "Order already confirmed");

        String responseCode = ipnParams.getOrDefault("vnp_ResponseCode", "99");
        String transactionStatus = ipnParams.getOrDefault("vnp_TransactionStatus", "99");
        boolean success = "00".equals(responseCode) && "00".equals(transactionStatus);

        PaymentWebhookRequest webhookRequest = PaymentWebhookRequest.builder()
                .paymentId(payment.getId())
                .providerEventId("VNPAY_" + ipnParams.getOrDefault("vnp_TransactionNo", txnRef))
                .eventType("IPN")
                .providerTransactionId(ipnParams.getOrDefault("vnp_TransactionNo", txnRef))
                .providerPaymentIntentId(txnRef)
                .status(success ? PaymentStatus.SUCCESS : PaymentStatus.FAILED)
                .failureCode(success ? null : responseCode)
                .failureMessage(ipnParams.getOrDefault("vnp_OrderInfo", "VNPAY payment failed"))
                .payloadJson(ipnParams.toString())
                .build();

        handleWebhook(PaymentProvider.VNPAY, webhookRequest);
        return new VnpayIpnResponse("00", "Confirm Success");
    }

    public String handleVnpayReturn(Map<String, String> returnParams) {
        if (!vnpayGatewayService.verifyCallbackSignature(returnParams)) {
            return "Chu ky khong hop le";
        }
        return "00".equals(returnParams.getOrDefault("vnp_ResponseCode", "99"))
                ? "GD Thanh cong"
                : "GD Khong thanh cong";
    }

    public String createVnPayUrl(long amount, String orderId, String ipAddress) {
        Map<String, String> vnpParams = vnPayConfig.getBasicVnPayParams();
        vnpParams.put("vnp_TxnRef", orderId);
        vnpParams.put("vnp_Amount", String.valueOf(amount * 100));
        vnpParams.put("vnp_OrderInfo", "Thanh toan don hang: " + orderId);
        vnpParams.put("vnp_IpAddr", ipAddress);

        Calendar cld = Calendar.getInstance(TimeZone.getTimeZone("Etc/GMT+7"));
        SimpleDateFormat formatter = new SimpleDateFormat("yyyyMMddHHmmss");
        vnpParams.put("vnp_CreateDate", formatter.format(cld.getTime()));
        cld.add(Calendar.MINUTE, 15);
        vnpParams.put("vnp_ExpireDate", formatter.format(cld.getTime()));

        String hashData = VNPayUtil.getPaymentURL(vnpParams, false);
        String vnpSecureHash = VNPayUtil.hmacSHA512(vnPayConfig.getSecretKey(), hashData);
        return vnPayConfig.getPayUrl() + "?" + VNPayUtil.getPaymentURL(vnpParams, true) + "&vnp_SecureHash=" + vnpSecureHash;
    }

    public boolean verifyCallback(Map<String, String> queryParams) {
        String vnpSecureHash = queryParams.get("vnp_SecureHash");
        queryParams.remove("vnp_SecureHash");
        queryParams.remove("vnp_SecureHashType");

        String hashData = VNPayUtil.getPaymentURL(queryParams, false);
        String checkHash = VNPayUtil.hmacSHA512(vnPayConfig.getSecretKey(), hashData);
        return checkHash.equalsIgnoreCase(vnpSecureHash);
    }

    private String buildRedirectUrl(Payment payment) {
        return "https://sandbox." + payment.getProvider().name().toLowerCase() + "/checkout/" + payment.getId();
    }
}
