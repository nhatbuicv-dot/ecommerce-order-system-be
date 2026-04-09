package com.ecommerce.platform.entity;

import com.ecommerce.platform.enums.PaymentProvider;
import com.ecommerce.platform.enums.PaymentStatus;
import jakarta.persistence.*;
import lombok.*;
import lombok.experimental.FieldDefaults;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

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
    PaymentProvider provider;

    @Column(nullable = false)
    Double amount;

    @Column(nullable = false, length = 3)
    String currency;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    @Builder.Default
    PaymentStatus status = PaymentStatus.INITIATED;

    @Column(nullable = false, unique = true, length = 100)
    String idempotencyKey;

    @Column(length = 100)
    String providerTransactionId;

    @Column(length = 100)
    String providerPaymentIntentId;

    @Column(length = 100)
    String failureCode;

    @Column(length = 1000)
    String failureMessage;

    @OneToMany(mappedBy = "payment", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    List<PaymentEvent> paymentEvents = new ArrayList<>();

    @CreationTimestamp
    @Column(updatable = false)
    LocalDateTime createdAt;

    @UpdateTimestamp
    LocalDateTime updatedAt;
}
