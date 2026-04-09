package com.ecommerce.platform.repository;

import com.ecommerce.platform.entity.PaymentEvent;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PaymentEventRepository extends JpaRepository<PaymentEvent, String> {
    boolean existsByProviderAndProviderEventId(String provider, String providerEventId);
}
