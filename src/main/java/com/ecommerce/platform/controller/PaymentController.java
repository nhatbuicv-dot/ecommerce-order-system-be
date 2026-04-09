package com.ecommerce.platform.controller;

import com.ecommerce.platform.dto.request.PaymentCreateRequest;
import com.ecommerce.platform.dto.request.PaymentWebhookRequest;
import com.ecommerce.platform.dto.request.VnpayQueryRequest;
import com.ecommerce.platform.dto.request.VnpayRefundRequest;
import com.ecommerce.platform.dto.response.ApiResponse;
import com.ecommerce.platform.dto.response.PaymentResponse;
import com.ecommerce.platform.dto.response.VnpayIpnResponse;
import com.ecommerce.platform.enums.PaymentProvider;
import com.ecommerce.platform.service.PaymentService;
import com.ecommerce.platform.service.VnpayTransactionService;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/payments")
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
public class PaymentController {

    PaymentService paymentService;
    VnpayTransactionService vnpayTransactionService;

    @PostMapping
    ApiResponse<PaymentResponse> createPayment(
            @RequestBody PaymentCreateRequest request,
            @RequestHeader("Idempotency-Key") String idempotencyKey
    ) {
        return ApiResponse.<PaymentResponse>builder()
                .result(paymentService.createPayment(request, idempotencyKey))
                .build();
    }

    @GetMapping("/{paymentId}")
    ApiResponse<PaymentResponse> getPayment(@PathVariable String paymentId) {
        return ApiResponse.<PaymentResponse>builder()
                .result(paymentService.getPayment(paymentId))
                .build();
    }

    @PostMapping("/webhooks/{provider}")
    ApiResponse<PaymentResponse> handleWebhook(
            @PathVariable PaymentProvider provider,
            @RequestBody PaymentWebhookRequest request
    ) {
        return ApiResponse.<PaymentResponse>builder()
                .result(paymentService.handleWebhook(provider, request))
                .build();
    }

    @GetMapping("/webhooks/vnpay/ipn")
    VnpayIpnResponse handleVnpayIpn(@RequestParam Map<String, String> params) {
        return paymentService.handleVnpayIpn(params);
    }

    @GetMapping("/webhooks/vnpay/return")
    ApiResponse<String> handleVnpayReturn(@RequestParam Map<String, String> params) {
        return ApiResponse.<String>builder()
                .result(paymentService.handleVnpayReturn(params))
                .build();
    }

    @PostMapping("/vnpay/querydr")
    ApiResponse<Map<String, Object>> queryTransaction(@RequestBody VnpayQueryRequest request) {
        return ApiResponse.<Map<String, Object>>builder()
                .result(vnpayTransactionService.queryTransaction(request))
                .build();
    }

    @PostMapping("/vnpay/refund")
    ApiResponse<Map<String, Object>> refundTransaction(@RequestBody VnpayRefundRequest request) {
        return ApiResponse.<Map<String, Object>>builder()
                .result(vnpayTransactionService.refundTransaction(request))
                .build();
    }
}
