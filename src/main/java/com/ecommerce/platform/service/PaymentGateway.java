package com.ecommerce.platform.service;

import com.ecommerce.platform.enums.PaymentProvider;

public interface PaymentGateway {
    PaymentProvider provider();

    PaymentGatewayResult createPaymentLink(PaymentGatewayRequest request);
}
