package com.ecommerce.platform.entity;

import jakarta.persistence.*;
import lombok.*;
import lombok.experimental.FieldDefaults;
import org.hibernate.annotations.CreationTimestamp;

import java.time.Instant;
import java.time.LocalDateTime;

@Entity
@Table(
        name = "payment_events",
        uniqueConstraints = {
                // Đảm bảo một sự kiện từ nhà cung cấp chỉ được xử lý một lần duy nhất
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
    String id; // ID định danh duy nhất cho bản ghi event (UUID)

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "payment_id", nullable = false)
    Payment payment; // Liên kết tới bản ghi Payment gốc (Lazy load để tối ưu)

    @Column(nullable = false, length = 30)
    String provider; // Tên nhà cung cấp gửi event (VNPAY, MOMO...)

    @Column(nullable = false, length = 100)
    String eventType; // Loại sự kiện (Ví dụ: PAYMENT_COMPLETED, REFUND_INITIATED)

    @Column(nullable = false, length = 100)
    String providerEventId; // ID duy nhất của sự kiện do phía đối tác cấp

    @Column(nullable = false)
    boolean signatureValid; // Trạng thái xác thực chữ ký (Checksum) của Webhook

    @Lob
    @Column(nullable = false)
    String payloadJson; // Nội dung thô (Raw JSON) nhận được từ nhà cung cấp

    @Column(length = 30)
    String processResult; // Kết quả xử lý nội bộ (PROCESSED, ERROR, IGNORED)

    @CreationTimestamp
    @Column(updatable = false)
    Instant processedAt; // Thời điểm hệ thống nhận và xử lý sự kiện (Dạng UTC)
}