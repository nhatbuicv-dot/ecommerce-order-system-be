package com.ecommerce.platform.service.gateway;

import com.ecommerce.platform.dto.request.PaymentGatewayRequest;
import com.ecommerce.platform.dto.response.PaymentGatewayResult;
import com.ecommerce.platform.enums.PaymentProvider;

public interface PaymentGateway {
    PaymentProvider provider();

    PaymentGatewayResult createPaymentLink(PaymentGatewayRequest request);
}
