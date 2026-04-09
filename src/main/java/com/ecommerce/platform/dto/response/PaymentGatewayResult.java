package com.ecommerce.platform.dto.response;

import lombok.Builder;
import lombok.Getter;

@Getter
@Builder
public class PaymentGatewayResult {
    private final String requestId;
    private final String providerTransactionId;
    private final String paymentUrl;
    private final String message;
    private final String rawResponse;
}
