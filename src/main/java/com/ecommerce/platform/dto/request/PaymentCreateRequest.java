package com.ecommerce.platform.dto.request;

import com.ecommerce.platform.enums.PaymentProvider;
import lombok.*;
import lombok.experimental.FieldDefaults;

import java.security.Provider;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE)
public class PaymentCreateRequest {
    String orderId;
    PaymentProvider provider;
    String returnUrl;
    String cancelUrl;
    String orderInfo;
    String bankCode;
    String clientIp;
}
