package com.ecommerce.platform.service;

import com.ecommerce.platform.dto.request.PaymentGatewayRequest;
import com.ecommerce.platform.dto.response.PaymentGatewayResult;
import com.ecommerce.platform.entity.Order;
import com.ecommerce.platform.enums.PaymentProvider;
import com.ecommerce.platform.exception.AppException;
import com.ecommerce.platform.exception.ErrorCode;
import com.ecommerce.platform.service.gateway.PaymentGateway;
import lombok.AccessLevel;
import lombok.experimental.FieldDefaults;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.*;

@Service
@FieldDefaults(level = AccessLevel.PRIVATE)
public class VnpayGatewayService implements PaymentGateway {

    @Value("${payment.vnpay.pay-url:https://sandbox.vnpayment.vn/paymentv2/vpcpay.html}")
    String payUrl;

    @Value("${payment.vnpay.tmn-code:}")
    String tmnCode;

    @Value("${payment.vnpay.hash-secret:}")
    String hashSecret;

    @Value("${payment.vnpay.return-url:http://localhost:8080/payments/webhooks/vnpay/return}")
    String defaultReturnUrl;

    @Override
    public PaymentProvider provider() {
        return PaymentProvider.VNPAY;
    }

    @Override
    public PaymentGatewayResult createPaymentLink(PaymentGatewayRequest request) {
        validateConfig();

        Order order = request.getOrder();
        long amount = order.getTotalPrice().longValue();

        Map<String, String> params = new TreeMap<>();
        params.put("vnp_Version", "2.1.0");
        params.put("vnp_Command", "pay");
        params.put("vnp_TmnCode", tmnCode);
        params.put("vnp_Amount", String.valueOf(amount * 100));
        params.put("vnp_CurrCode", "VND");
        params.put("vnp_TxnRef", request.getRequestId());
        params.put("vnp_OrderInfo", StringUtils.hasText(request.getOrderInfo())
                ? request.getOrderInfo() : "Thanh toan don " + order.getId());
        params.put("vnp_OrderType", "other");
        params.put("vnp_Locale", "vn");
        params.put("vnp_ReturnUrl", StringUtils.hasText(request.getReturnUrl())
                ? request.getReturnUrl() : defaultReturnUrl);
        params.put("vnp_IpAddr", StringUtils.hasText(request.getClientIp())
                ? request.getClientIp() : "127.0.0.1");
        params.put("vnp_CreateDate", nowGmt7());
        params.put("vnp_ExpireDate", expireAfterMinutes(15));

        if (StringUtils.hasText(request.getBankCode())) {
            params.put("vnp_BankCode", request.getBankCode());
        }

        String hashData = buildHashData(params);
        String secureHash = hmacSHA512(hashData);
        params.put("vnp_SecureHash", secureHash);

        String paymentUrl = payUrl + "?" + buildQuery(params);

        return PaymentGatewayResult.builder()
                .requestId(request.getRequestId())
                .providerTransactionId(request.getRequestId())
                .paymentUrl(paymentUrl)
                .message("VNPay payment link created")
                .rawResponse("{}")
                .build();
    }

    public boolean verifyCallbackSignature(Map<String, String> params) {
        if (params == null || !params.containsKey("vnp_SecureHash")) return false;

        Map<String, String> signParams = new TreeMap<>();
        for (Map.Entry<String, String> entry : params.entrySet()) {
            if (!"vnp_SecureHash".equals(entry.getKey())
                    && !"vnp_SecureHashType".equals(entry.getKey())
                    && StringUtils.hasText(entry.getValue())) {
                signParams.put(entry.getKey(), entry.getValue());
            }
        }

        String expected = hmacSHA512(buildHashData(signParams));
        return expected.equals(params.get("vnp_SecureHash"));
    }

    public String hmacSHA512(String data) {
        return hmacSHA512(hashSecret, data);
    }

    private String nowGmt7() {
        return LocalDateTime.now(ZoneId.of("Asia/Ho_Chi_Minh"))
                .format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"));
    }

    private String expireAfterMinutes(int minutes) {
        return LocalDateTime.now(ZoneId.of("Asia/Ho_Chi_Minh"))
                .plusMinutes(minutes)
                .format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"));
    }

    private String buildHashData(Map<String, String> params) {
        StringBuilder sb = new StringBuilder();
        for (Map.Entry<String, String> entry : params.entrySet()) {
            if (sb.length() > 0) sb.append("&");
            sb.append(entry.getKey()).append("=")
                    .append(URLEncoder.encode(entry.getValue(), StandardCharsets.US_ASCII));
        }
        return sb.toString();
    }

    private String buildQuery(Map<String, String> params) {
        StringBuilder sb = new StringBuilder();
        for (Map.Entry<String, String> entry : params.entrySet()) {
            if (sb.length() > 0) sb.append("&");
            sb.append(URLEncoder.encode(entry.getKey(), StandardCharsets.US_ASCII))
                    .append("=")
                    .append(URLEncoder.encode(entry.getValue(), StandardCharsets.US_ASCII));
        }
        return sb.toString();
    }

    private String hmacSHA512(String key, String data) {
        try {
            Mac mac = Mac.getInstance("HmacSHA512");
            SecretKeySpec secretKeySpec = new SecretKeySpec(
                    key.getBytes(StandardCharsets.UTF_8), "HmacSHA512");
            mac.init(secretKeySpec);
            byte[] bytes = mac.doFinal(data.getBytes(StandardCharsets.UTF_8));
            StringBuilder hash = new StringBuilder();
            for (byte b : bytes) hash.append(String.format("%02x", b));
            return hash.toString();
        } catch (Exception e) {
            throw new AppException(ErrorCode.PAYMENT_PROVIDER_ERROR);
        }
    }

    private void validateConfig() {
        if (!StringUtils.hasText(tmnCode) || !StringUtils.hasText(hashSecret)) {
            throw new AppException(ErrorCode.PAYMENT_PROVIDER_CONFIG_INVALID);
        }
    }
}