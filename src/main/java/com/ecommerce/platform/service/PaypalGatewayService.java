package com.ecommerce.platform.service;

import com.ecommerce.platform.dto.request.PaymentGatewayRequest;
import com.ecommerce.platform.dto.response.PaymentGatewayResult;
import com.ecommerce.platform.enums.PaymentProvider;
import com.ecommerce.platform.service.gateway.PaymentGateway;
import org.springframework.stereotype.Service;

@Service
public class PaypalGatewayService implements PaymentGateway {
    @Override
    public PaymentProvider provider() {
        return PaymentProvider.PAYPAL;
    }

    @Override
    public PaymentGatewayResult createPaymentLink(PaymentGatewayRequest request) {
        String paymentUrl = "https://www.sandbox.paypal.com/checkoutnow?token=" + request.getRequestId();
        return PaymentGatewayResult.builder()
                .requestId(request.getRequestId())
                .paymentUrl(paymentUrl)
                .message("PayPal sandbox payment link created")
                .rawResponse("{}")
                .build();
    }
}
