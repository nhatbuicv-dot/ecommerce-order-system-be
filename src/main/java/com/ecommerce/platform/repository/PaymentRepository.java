package com.ecommerce.platform.repository;

import com.ecommerce.platform.entity.Payment;
import com.ecommerce.platform.enums.PaymentStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.time.Instant;
import java.util.List;
import java.util.Optional;

public interface PaymentRepository extends JpaRepository<Payment, String> {
    Optional<Payment> findByIdempotencyKey(String idempotencyKey);

    @Query("select p from Payment p where p.status = :status and p.createdAt < :before ")
    List<Payment> findAllByStatusAndCreatedAtBefore(@Param("status") PaymentStatus status,@Param("before") Instant before);
}
