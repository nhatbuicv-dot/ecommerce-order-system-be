package com.ecommerce.platform.repository;

import com.ecommerce.platform.dto.response.ProductListResponse;
import com.ecommerce.platform.entity.Category;
import com.ecommerce.platform.entity.Product;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.Optional;

public interface ProductRepository extends JpaRepository<Product, String> {

    Optional<Product> findByName(String productName);

    @EntityGraph(attributePaths = {"category"})
    Page<Product> findAll(Pageable pageable);

    @Override
    @EntityGraph(attributePaths = {"category", "variants", "variants.color", "images", "images.color"})
    Optional<Product> findById(String id);

    @Query(
            value = """
                        SELECT new com.ecommerce.platform.dto.response.ProductListResponse(
                            p.id,
                            p.name,
                            p.brand,
                            p.minPrice,
                            p.maxPrice,
                            MIN(img.imageUrl)
                        )
                        FROM Product p
                        LEFT JOIN p.images img
                        GROUP BY p.id, p.name, p.brand, p.minPrice, p.maxPrice
                    """,
            countQuery = "SELECT COUNT(p) FROM Product p"
    )
    Page<ProductListResponse> getProductList(Pageable pageable);

    @Query(
            value = """
        SELECT new com.ecommerce.platform.dto.response.ProductListResponse(
            p.id, 
            p.name, 
            p.brand, 
            p.minPrice, 
            p.maxPrice, 
            MIN(img.imageUrl)
        )
        FROM Product p
        LEFT JOIN p.images img
        LEFT JOIN p.category c
        WHERE c.name = :category
        GROUP BY p.id, p.name, p.brand, p.minPrice, p.maxPrice
    """,
            countQuery = "SELECT COUNT(p) FROM Product p WHERE p.category = :category"
    )
    Page<ProductListResponse> getProductListByCategory(@Param("category") String category, Pageable pageable);

}