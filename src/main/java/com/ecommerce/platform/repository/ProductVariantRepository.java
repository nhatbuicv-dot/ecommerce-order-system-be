package com.ecommerce.platform.repository;

import com.ecommerce.platform.entity.ProductVariant;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface ProductVariantRepository extends JpaRepository<ProductVariant, String> {
    List<ProductVariant> findAllByProductId(String productId);

    @Modifying
    @Query("update ProductVariant pv set pv.quantity = pv.quantity - :quantity , pv.version = pv.version + 1 where pv.id = :id and pv.quantity >= :quantity and pv.version = :version ")
    int decreaseStock(@Param("id") String id, @Param("quantity") int quantity, @Param("version") Long version);
}
