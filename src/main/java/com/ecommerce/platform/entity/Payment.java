package com.ecommerce.platform.entity;

import com.ecommerce.platform.enums.PaymentProvider;
import com.ecommerce.platform.enums.PaymentStatus;
import jakarta.persistence.*;
import lombok.*;
import lombok.experimental.FieldDefaults;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

import java.time.Instant;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(
        name = "payments",
        indexes = {
                @Index(name = "idx_payment_provider_transaction_id", columnList = "providerTransactionId"),
                @Index(name = "idx_payment_provider_payment_intent_id", columnList = "providerPaymentIntentId")
        }
)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE)
public class Payment {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    String id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "order_id", nullable = false)
    Order order;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    PaymentProvider provider; // Nhà cung cấp: VNPAY, MOMO,

    @Column(nullable = false)
    Double amount; // Số tiền thanh toán

    @Column(nullable = false, length = 3)
    String currency; // đơn vị tiền

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    @Builder.Default
    PaymentStatus status = PaymentStatus.INITIATED;

    @Column(nullable = false, unique = true, length = 100)
    String idempotencyKey; // Khóa chống trùng lặp request từ Frontend/Client

    @Column(length = 100)
    String providerTransactionId; // Mã giao dịch phía đối tác

    @Column(length = 100)
    String providerPaymentIntentId; //Mã định danh phiên thanh toán

    @Column(length = 100)
    String failureCode;

    @Column(length = 1000)
    String failureMessage;

    @OneToMany(mappedBy = "payment", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    List<PaymentEvent> paymentEvents = new ArrayList<>();

    @CreationTimestamp
    @Column(updatable = false)
    Instant createdAt;

    @UpdateTimestamp
    Instant updatedAt;
}