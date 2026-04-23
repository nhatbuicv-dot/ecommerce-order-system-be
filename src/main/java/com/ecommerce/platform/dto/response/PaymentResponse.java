package com.ecommerce.platform.dto.response;

import com.ecommerce.platform.enums.PaymentProvider;
import com.ecommerce.platform.enums.PaymentStatus;
import lombok.*;
import lombok.experimental.FieldDefaults;

import java.time.Instant;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@FieldDefaults(level = AccessLevel.PRIVATE)
public class PaymentResponse {
    String paymentId;
    String orderId;
    PaymentProvider provider;
    PaymentStatus status;
    Double amount;
    String currency;
    String redirectUrl;
    String providerTransactionId;
    String failureCode;
    String failureMessage;
    Instant createdAt;
    Instant updatedAt;
}
