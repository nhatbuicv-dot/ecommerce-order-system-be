package com.ecommerce.platform.service.gateway;

import com.ecommerce.platform.enums.PaymentProvider;
import com.ecommerce.platform.exception.AppException;
import com.ecommerce.platform.exception.ErrorCode;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import org.springframework.stereotype.Component;

import java.util.EnumMap;
import java.util.List;
import java.util.Map;

@Component
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
public class PaymentGatewayFactory {

    List<PaymentGateway> gateways;

    public PaymentGateway getGateway(PaymentProvider provider) {
        Map<PaymentProvider, PaymentGateway> gatewayMap = new EnumMap<>(PaymentProvider.class);
        gateways.forEach(gateway -> gatewayMap.put(gateway.provider(), gateway));

        PaymentGateway selectedGateway = gatewayMap.get(provider);
        if (selectedGateway == null) {
            throw new AppException(ErrorCode.PAYMENT_PROVIDER_NOT_SUPPORTED);
        }

        return selectedGateway;
    }
}
