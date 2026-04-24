package com.ecommerce.platform.controller;

import com.ecommerce.platform.dto.request.PaymentCreateRequest;
import com.ecommerce.platform.dto.response.ApiResponse;
import com.ecommerce.platform.dto.response.PaymentResponse;
import com.ecommerce.platform.dto.response.VnpayIpnResponse;
import com.ecommerce.platform.service.PaymentCallbackService;
import com.ecommerce.platform.service.PaymentService;
import jakarta.servlet.http.HttpServletResponse;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import org.springframework.web.bind.annotation.*;

import java.io.IOException;
import java.util.Map;

@RestController
@RequestMapping("/payments")
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
public class PaymentController {

    PaymentService paymentService;
    PaymentCallbackService paymentCallbackService;

    @PostMapping
    ApiResponse<PaymentResponse> createPayment(
            @RequestBody PaymentCreateRequest request,
            @RequestHeader("Idempotency-Key") String idempotencyKey
    ) {
        return ApiResponse.<PaymentResponse>builder()
                .result(paymentService.createPayment(request, idempotencyKey))
                .build();
    }

    @GetMapping("/vnpay/ipn")
    VnpayIpnResponse handleVnpayIpn(@RequestParam Map<String, String> params) {
        return paymentCallbackService.handleVnpayIpn(params);
    }

    @GetMapping("/vnpay/return")
    public void handleVnpayReturn(
            @RequestParam Map<String, String> params,
            HttpServletResponse response
    ) throws IOException {
        String result = paymentCallbackService.handleVnpayReturn(params);
        String status = "Thanh toan thanh cong".equals(result) ? "success" : "failed";
        String txnRef = params.get("vnp_TxnRef");

        response.sendRedirect("http://localhost:3000/payment-result?status=" + status + "&orderId=" + txnRef);
    }
}