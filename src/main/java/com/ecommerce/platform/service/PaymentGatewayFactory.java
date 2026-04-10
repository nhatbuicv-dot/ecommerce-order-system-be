package com.ecommerce.platform.service;

import com.ecommerce.platform.enums.PaymentProvider;
import com.ecommerce.platform.service.gateway.PaymentGateway;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import org.springframework.stereotype.Component;

import java.util.List;

@Component
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
public class PaymentGatewayFactory {
    private List<PaymentGateway> allGateways;

    public PaymentGateway getGateway(PaymentProvider provider) {
        for (PaymentGateway machine : allGateways) {
            if (machine.provider().equals(provider)) {
                return machine;
            }
        }
        throw new RuntimeException("Hệ thống chưa hỗ trợ thanh toán này!");
    }
}