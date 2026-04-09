package com.ecommerce.platform.dto.request;

import com.ecommerce.platform.entity.Order;
import lombok.Builder;
import lombok.Getter;

@Getter
@Builder
public class PaymentGatewayRequest {
    private final Order order;
    private final String requestId;
    private final String returnUrl;
    private final String orderInfo;
    private final String bankCode;
    private final String clientIp;
}
