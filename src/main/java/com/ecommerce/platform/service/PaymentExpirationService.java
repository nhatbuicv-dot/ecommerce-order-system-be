package com.ecommerce.platform.service;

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
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;

import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.List;

@Service
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
@Slf4j
public class PaymentExpirationService {

    PaymentRepository paymentRepository;
    OrderService orderService;
    OrderRepository orderRepository;


    @Scheduled(fixedRate = 300000)   // Chạy mỗi 5 phút
    @Transactional
    public void expirePendingPayments() {
        Instant expirePendingPayments = Instant.now().minus(15, ChronoUnit.MINUTES); // minus : hàm trừ đi 1 khoảng tg từ lúc tạo

        List<Payment> paymentList = paymentRepository.findAllByStatusAndCreatedAtBefore(PaymentStatus.PENDING, expirePendingPayments);

        for (Payment payment : paymentList) {
            payment.setStatus(PaymentStatus.EXPIRED);
            payment.setFailureMessage("Payment expired after 15 minutes");
            paymentRepository.save(payment);

            Order order = payment.getOrder();
            if (order.getOrderStatus() == OrderStatus.PENDING) {
                order.setOrderStatus(OrderStatus.CANCELLED);
                orderService.handleReturnStock(order);
                orderRepository.save(order);
            }
        }

    }
}
