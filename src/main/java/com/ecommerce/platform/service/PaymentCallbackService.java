package com.ecommerce.platform.service;

import com.ecommerce.platform.dto.response.VnpayIpnResponse;
import com.ecommerce.platform.entity.Order;
import com.ecommerce.platform.entity.Payment;
import com.ecommerce.platform.enums.OrderStatus;
import com.ecommerce.platform.enums.PaymentStatus;
import com.ecommerce.platform.repository.OrderRepository;
import com.ecommerce.platform.repository.PaymentRepository;
import jakarta.transaction.Transactional;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.Map;

@Service
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
@Slf4j
public class PaymentCallbackService {

    PaymentRepository paymentRepository;
    OrderRepository orderRepository;
    OrderService orderService;
    VnpayGatewayService vnpayGatewayService;

    // Helper: huỷ order + hoàn kho
    private void cancelOrderAndReturnStock(Order order) {
        if (order.getOrderStatus() == OrderStatus.PENDING) {
            order.setOrderStatus(OrderStatus.CANCELLED);
            orderService.handleReturnStock(order);
            orderRepository.save(order);
        }
    }

    @Transactional
    public VnpayIpnResponse handleVnpayIpn(Map<String, String> params) {

        // 1. Verify chữ ký
        if (!vnpayGatewayService.verifyCallbackSignature(params)) {
            return new VnpayIpnResponse("97", "Invalid Checksum");
        }

        // 2. Lấy txnRef (chính là idempotencyKey)
        String txnRef = params.get("vnp_TxnRef");
        if (!StringUtils.hasText(txnRef)) {
            return new VnpayIpnResponse("01", "Order not Found");
        }

        // 3. Tìm payment
        Payment payment = paymentRepository.findByIdempotencyKey(txnRef).orElse(null);
        if (payment == null) {
            log.warn("VNPAY IPN payment not found: txnRef={}", txnRef);
            return new VnpayIpnResponse("01", "Order not Found");
        }

        // 4. Kiểm tra số tiền
        long callbackAmount = Long.parseLong(params.getOrDefault("vnp_Amount", "0"));
        long expectedAmount = payment.getAmount().longValue() * 100;
        if (callbackAmount != expectedAmount) {
            log.warn("VNPAY IPN invalid amount: expected={}, got={}", expectedAmount, callbackAmount);
            return new VnpayIpnResponse("04", "Invalid Amount");
        }

        // 5. Nếu đã xử lý rồi thì bỏ qua (idempotent)
        if (payment.getStatus() == PaymentStatus.SUCCESS) {
            return new VnpayIpnResponse("02", "Order already confirmed");
        }

        // 6. Xác định kết quả
        String responseCode = params.getOrDefault("vnp_ResponseCode", "99");
        String transactionStatus = params.getOrDefault("vnp_TransactionStatus", "99");
        String transNo = params.getOrDefault("vnp_TransactionNo", txnRef);
        boolean success = "00".equals(responseCode) && "00".equals(transactionStatus);

        // 7. Cập nhật payment
        payment.setProviderTransactionId(transNo);
        if (success) {
            payment.setStatus(PaymentStatus.SUCCESS);
            payment.getOrder().setOrderStatus(OrderStatus.COMPLETED);
            log.info("Payment success: txnRef={}, transNo={}", txnRef, transNo);
        } else {
            payment.setStatus(PaymentStatus.FAILED);
            payment.setFailureCode(responseCode);
            payment.setFailureMessage(params.getOrDefault("vnp_OrderInfo", "Payment failed"));
            cancelOrderAndReturnStock(payment.getOrder());
            log.info("Payment failed: txnRef={}, responseCode={}", txnRef, responseCode);
        }

        paymentRepository.save(payment);

        return new VnpayIpnResponse("00", "Confirm Success");
    }

    @Transactional
    public String handleVnpayReturn(Map<String, String> params) {

        // 1. Verify chữ ký
        if (!vnpayGatewayService.verifyCallbackSignature(params)) {
            return "Chu ky khong hop le";
        }

        // 2. Lấy thông tin thanh toán
        String txnRef = params.get("vnp_TxnRef");
        String responseCode = params.get("vnp_ResponseCode");

        // 3. Tìm payment
        Payment payment = paymentRepository.findByIdempotencyKey(txnRef).orElse(null);
        if (payment == null || payment.getStatus() != PaymentStatus.PENDING) {
            return "00".equals(responseCode) ? "Thanh toan thanh cong" : "Thanh toan that bai";
        }

        // 4. Cập nhật theo kết quả
        if ("00".equals(responseCode)) {
            payment.setStatus(PaymentStatus.SUCCESS);
            payment.getOrder().setOrderStatus(OrderStatus.COMPLETED);
            log.info("VNPAY Return - Payment success: txnRef={}", txnRef);
        } else {
            payment.setStatus(PaymentStatus.FAILED);
            cancelOrderAndReturnStock(payment.getOrder());
            log.info("VNPAY Return - Payment failed: txnRef={}, responseCode={}", txnRef, responseCode);
        }

        paymentRepository.save(payment);

        return "00".equals(responseCode) ? "Thanh toan thanh cong" : "Thanh toan that bai";
    }
}