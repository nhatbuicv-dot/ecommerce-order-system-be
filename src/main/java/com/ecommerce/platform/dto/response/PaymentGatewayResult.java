package com.ecommerce.platform.dto.response;

import lombok.*;
import lombok.experimental.FieldDefaults;

@Data
@Builder
@FieldDefaults(level = AccessLevel.PRIVATE , makeFinal = true)
public class PaymentGatewayResult {
    String requestId;
    String providerTransactionId;
    String paymentUrl;
    String message;
    String rawResponse;
}
// thông tin bên thanh toán trả về