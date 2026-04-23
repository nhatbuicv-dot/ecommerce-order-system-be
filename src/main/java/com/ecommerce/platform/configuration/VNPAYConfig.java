package com.ecommerce.platform.configuration;

import lombok.Getter;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Configuration;

import java.util.HashMap;
import java.util.Map;

@Configuration
public class VNPAYConfig {

    @Value("${payment.vnpay.tmn-code}")
    String tmnCode;

    @Getter
    @Value("${payment.vnpay.hash-secret}")
    String secretKey;

    @Getter
    @Value("${payment.vnpay.pay-url}")
    String payUrl;

    @Value("${payment.vnpay.return-url}")
    String returnUrl;

    public Map<String, String> getBasicVnPayParams() {
        Map<String, String> params = new HashMap<>();
        params.put("vnp_Version", "2.1.0");
        params.put("vnp_Command", "pay");
        params.put("vnp_TmnCode", tmnCode);
        params.put("vnp_CurrCode", "VND");
        params.put("vnp_Locale", "vn");
        params.put("vnp_ReturnUrl", returnUrl);
        params.put("vnp_OrderType", "other");
        return params;
    }

}