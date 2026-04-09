package com.ecommerce.platform.entity;

import jakarta.persistence.*;
import lombok.*;
import lombok.experimental.FieldDefaults;
import org.hibernate.annotations.CreationTimestamp;

import java.time.LocalDateTime;

@Entity
@Table(
        name = "payment_events",
        uniqueConstraints = {
                @UniqueConstraint(name = "uk_provider_event", columnNames = {"provider", "providerEventId"})
        }
)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE)
public class PaymentEvent {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    String id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "payment_id", nullable = false)
    Payment payment;

    @Column(nullable = false, length = 30)
    String provider;

    @Column(nullable = false, length = 100)
    String eventType;

    @Column(nullable = false, length = 100)
    String providerEventId;

    @Column(nullable = false)
    boolean signatureValid;

    @Lob
    @Column(nullable = false)
    String payloadJson;

    @Column(length = 30)
    String processResult;

    @CreationTimestamp
    @Column(updatable = false)
    LocalDateTime processedAt;
}
