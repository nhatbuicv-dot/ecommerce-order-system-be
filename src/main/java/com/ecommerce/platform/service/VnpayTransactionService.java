package com.ecommerce.platform.service;

import com.ecommerce.platform.dto.request.VnpayQueryRequest;
import com.ecommerce.platform.dto.request.VnpayRefundRequest;
import com.ecommerce.platform.exception.AppException;
import com.ecommerce.platform.exception.ErrorCode;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.Duration;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.LinkedHashMap;
import java.util.Map;

@Service
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE)
public class VnpayTransactionService {

    final ObjectMapper objectMapper;
    final VnpayGatewayService vnpayGatewayService;

    @Value("${payment.vnpay.api-url:https://sandbox.vnpayment.vn/merchant_webapi/api/transaction}")
    String apiUrl;

    @Value("${payment.vnpay.tmn-code:}")
    String tmnCode;

    public Map<String, Object> queryTransaction(VnpayQueryRequest request) {
        validateBase();

        Map<String, String> payload = new LinkedHashMap<>();
        payload.put("vnp_RequestId", request.getTxnRef() + "Q");
        payload.put("vnp_Version", "2.1.0");
        payload.put("vnp_Command", "querydr");
        payload.put("vnp_TmnCode", tmnCode);
        payload.put("vnp_TxnRef", request.getTxnRef());
        payload.put("vnp_OrderInfo", "Query transaction " + request.getTxnRef());
        payload.put("vnp_TransactionDate", request.getTransactionDate());
        payload.put("vnp_CreateDate", nowGmt7());
        payload.put("vnp_IpAddr", "127.0.0.1");

        String hashData = String.join("|",
                payload.get("vnp_RequestId"),
                payload.get("vnp_Version"),
                payload.get("vnp_Command"),
                payload.get("vnp_TmnCode"),
                payload.get("vnp_TxnRef"),
                payload.get("vnp_TransactionDate"),
                payload.get("vnp_CreateDate"),
                payload.get("vnp_IpAddr"),
                payload.get("vnp_OrderInfo"));

        payload.put("vnp_SecureHash", vnpayGatewayService.hmacSHA512(hashData));

        return callTransactionApi(payload);
    }

    public Map<String, Object> refundTransaction(VnpayRefundRequest request) {
        validateBase();

        Map<String, String> payload = new LinkedHashMap<>();
        payload.put("vnp_RequestId", request.getTxnRef() + "R");
        payload.put("vnp_Version", "2.1.0");
        payload.put("vnp_Command", "refund");
        payload.put("vnp_TmnCode", tmnCode);
        payload.put("vnp_TransactionType", StringUtils.hasText(request.getTransactionType()) ? request.getTransactionType() : "02");
        payload.put("vnp_TxnRef", request.getTxnRef());
        payload.put("vnp_Amount", String.valueOf(request.getAmount() * 100));
        payload.put("vnp_OrderInfo", "Refund " + request.getTxnRef());
        payload.put("vnp_TransactionDate", request.getTransactionDate());
        payload.put("vnp_CreateBy", StringUtils.hasText(request.getCreateBy()) ? request.getCreateBy() : "system");
        payload.put("vnp_CreateDate", nowGmt7());
        payload.put("vnp_IpAddr", "127.0.0.1");

        String hashData = String.join("|",
                payload.get("vnp_RequestId"),
                payload.get("vnp_Version"),
                payload.get("vnp_Command"),
                payload.get("vnp_TmnCode"),
                payload.get("vnp_TransactionType"),
                payload.get("vnp_TxnRef"),
                payload.get("vnp_Amount"),
                payload.get("vnp_TransactionDate"),
                payload.get("vnp_CreateBy"),
                payload.get("vnp_CreateDate"),
                payload.get("vnp_IpAddr"),
                payload.get("vnp_OrderInfo"));

        payload.put("vnp_SecureHash", vnpayGatewayService.hmacSHA512(hashData));

        return callTransactionApi(payload);
    }

    private Map<String, Object> callTransactionApi(Map<String, String> payload) {
        try {
            HttpClient client = HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(30)).build();
            HttpRequest httpRequest = HttpRequest.newBuilder()
                    .uri(URI.create(apiUrl))
                    .timeout(Duration.ofSeconds(30))
                    .header("Content-Type", "application/json")
                    .POST(HttpRequest.BodyPublishers.ofString(objectMapper.writeValueAsString(payload), StandardCharsets.UTF_8))
                    .build();
            HttpResponse<String> response = client.send(httpRequest, HttpResponse.BodyHandlers.ofString());
            return objectMapper.readValue(response.body(), new TypeReference<>() {
            });
        } catch (Exception e) {
            throw new AppException(ErrorCode.PAYMENT_PROVIDER_ERROR);
        }
    }

    private String nowGmt7() {
        return LocalDateTime.now(ZoneId.of("Asia/Ho_Chi_Minh")).format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"));
    }

    private void validateBase() {
        if (!StringUtils.hasText(tmnCode)) {
            throw new AppException(ErrorCode.PAYMENT_PROVIDER_CONFIG_INVALID);
        }
    }
}
