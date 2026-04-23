package com.ecommerce.platform.dto.request;

import com.ecommerce.platform.entity.Order;
import lombok.*;
import lombok.experimental.FieldDefaults;

@Data
@Builder
@AllArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE , makeFinal = true)
public class PaymentGatewayRequest {
    Order order;
    String requestId;
    String returnUrl;
    String orderInfo;
    String bankCode;
    String clientIp;
}