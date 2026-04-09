package com.ecommerce.platform.controller;

import com.ecommerce.platform.service.PaymentService;
import com.ecommerce.platform.service.VNPayUtil;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

@RestController
@RequestMapping("/api/v1/payment")
@RequiredArgsConstructor
public class SimplePaymentController {

    private final PaymentService paymentService;

    @GetMapping("/vn-pay")
    public ResponseEntity<String> getVnPayLink(
            @RequestParam long amount,
            @RequestParam String orderId,
            HttpServletRequest request
    ) {
        String ipAddress = VNPayUtil.getIpAddress(request);
        String paymentUrl = paymentService.createVnPayUrl(amount, orderId, ipAddress);
        return ResponseEntity.ok(paymentUrl);
    }

    @GetMapping("/vn-pay-callback")
    public ResponseEntity<String> paymentCallback(@RequestParam Map<String, String> queryParams) {
        if (paymentService.verifyCallback(queryParams)) {
            String responseCode = queryParams.get("vnp_ResponseCode");
            if ("00".equals(responseCode)) {
                return ResponseEntity.ok("Thanh toán thành công đơn hàng " + queryParams.get("vnp_TxnRef"));
            }
        }
        return ResponseEntity.status(HttpStatus.BAD_REQUEST).body("Thanh toán thất bại");
    }
}
