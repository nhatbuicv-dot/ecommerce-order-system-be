package com.ecommerce.platform.controller;

import com.ecommerce.platform.dto.request.PaymentCreateRequest;
import com.ecommerce.platform.dto.response.ApiResponse;
import com.ecommerce.platform.dto.response.PaymentResponse;
import com.ecommerce.platform.service.PaymentService;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/payments")
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
public class PaymentController {

    PaymentService paymentService;

    @PostMapping
    ApiResponse<PaymentResponse> createPayment(
            @RequestBody PaymentCreateRequest request,
            @RequestHeader("Idempotency-Key") String idempotencyKey
    ) {
        return ApiResponse.<PaymentResponse>builder()
                .result(paymentService.createPayment(request, idempotencyKey))
                .build();
    }

}