package com.ecommerce.platform.dto.request;

import com.ecommerce.platform.enums.PaymentProvider;
import lombok.*;
import lombok.experimental.FieldDefaults;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@FieldDefaults(level = AccessLevel.PRIVATE)
public class PaymentCreateRequest {
    String orderId;
    PaymentProvider provider;
    String returnUrl;
    String orderInfo;
    String bankCode;
    String clientIp;
}
