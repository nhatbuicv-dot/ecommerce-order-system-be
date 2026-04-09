package com.ecommerce.platform.dto.request;

import com.ecommerce.platform.enums.PaymentStatus;
import lombok.*;
import lombok.experimental.FieldDefaults;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@FieldDefaults(level = AccessLevel.PRIVATE)
public class PaymentWebhookRequest {
    String paymentId;
    String providerEventId;
    String eventType;
    PaymentStatus status;
    String providerTransactionId;
    String providerPaymentIntentId;
    String failureCode;
    String failureMessage;
    String payloadJson;
    Boolean signatureValid;
}
