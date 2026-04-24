package com.ecommerce.platform.service;

import com.ecommerce.platform.dto.request.PaymentCreateRequest;
import com.ecommerce.platform.dto.request.PaymentGatewayRequest;
import com.ecommerce.platform.dto.response.PaymentGatewayResult;
import com.ecommerce.platform.dto.response.PaymentResponse;
import com.ecommerce.platform.entity.Order;
import com.ecommerce.platform.entity.Payment;
import com.ecommerce.platform.enums.OrderStatus;
import com.ecommerce.platform.enums.PaymentStatus;
import com.ecommerce.platform.exception.AppException;
import com.ecommerce.platform.exception.ErrorCode;
import com.ecommerce.platform.repository.OrderRepository;
import com.ecommerce.platform.repository.PaymentRepository;
import com.ecommerce.platform.service.gateway.PaymentGateway;
import jakarta.transaction.Transactional;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
@Service
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
@Slf4j
public class PaymentService {

    PaymentRepository paymentRepository;
    OrderRepository orderRepository;
    PaymentGatewayFactory paymentGatewayFactory;
    MappingService mappingService;

    private void validate(PaymentCreateRequest req, String key) {
        if (req == null
                || !StringUtils.hasText(req.getOrderId())
                || req.getProvider() == null
                || !StringUtils.hasText(req.getReturnUrl())) {
            throw new AppException(ErrorCode.PAYMENT_REQUEST_INVALID);
        }

        if (!StringUtils.hasText(key)) {
            throw new AppException(ErrorCode.PAYMENT_IDEMPOTENCY_KEY_REQUIRED);
        }
    }

    private PaymentResponse createNewPaymentLink(Payment payment, PaymentCreateRequest req) {

        PaymentGateway gateway = paymentGatewayFactory.getGateway(payment.getProvider());

        PaymentGatewayRequest gatewayRequest = PaymentGatewayRequest.builder()
                .order(payment.getOrder())
                .requestId(payment.getIdempotencyKey())
                .returnUrl(req.getReturnUrl())
                .orderInfo("Thanh toan don hang " + payment.getOrder().getId())
                .bankCode(req.getBankCode())
                .clientIp(req.getClientIp())
                .build();

        PaymentGatewayResult result = gateway.createPaymentLink(gatewayRequest);

        if (StringUtils.hasText(result.getProviderTransactionId())) {
            payment.setProviderTransactionId(result.getProviderTransactionId());
            paymentRepository.save(payment);
        }

        return mappingService.toPaymentResponse(payment, result.getPaymentUrl());
    }

    @Transactional
    public PaymentResponse createPayment(PaymentCreateRequest req, String idempotencyKey) {
        validate(req, idempotencyKey);

        // check idempotencyKey
        Payment existing = paymentRepository.findByIdempotencyKey(idempotencyKey)
                .orElse(null);
        // nếu đã có
        if (existing != null) {
            //nếu đã hoàn thành thì ko cho thanh toán nữa
            if (existing.getStatus() == PaymentStatus.SUCCESS) {
                throw new AppException(ErrorCode.PAYMENT_ALREADY_COMPLETED);
            }

            return createNewPaymentLink(existing, req);
        }

        Order order = orderRepository.findById(req.getOrderId())
                .orElseThrow(() -> new AppException(ErrorCode.ORDER_NOT_FOUND));

        if (order.getOrderStatus() != OrderStatus.PENDING) {
            throw new AppException(ErrorCode.ORDER_INVALID_FOR_PAYMENT);
        }

        Payment payment = Payment.builder()
                .order(order)
                .idempotencyKey(idempotencyKey)
                .provider(req.getProvider())
                .amount(order.getTotalPrice())
                .currency("VND")
                .status(PaymentStatus.PENDING)
                .build();

        paymentRepository.save(payment);

        return createNewPaymentLink(payment, req);
    }


}