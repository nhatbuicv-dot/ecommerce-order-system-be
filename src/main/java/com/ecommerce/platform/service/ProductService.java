package com.ecommerce.platform.service;

import com.ecommerce.platform.dto.request.ProductCreateRequest;
import com.ecommerce.platform.dto.request.ProductUpdateRequest;
import com.ecommerce.platform.dto.response.PageResponse;
import com.ecommerce.platform.dto.response.ProductListResponse;
import com.ecommerce.platform.dto.response.ProductResponse;
import com.ecommerce.platform.entity.*;
import com.ecommerce.platform.exception.AppException;
import com.ecommerce.platform.exception.ErrorCode;
import com.ecommerce.platform.mapper.ProductMapper;
import com.ecommerce.platform.mapper.ProductVariantMapper;
import com.ecommerce.platform.repository.CategoryRepository;
import com.ecommerce.platform.repository.ColorRepository;
import com.ecommerce.platform.repository.ProductRepository;
import jakarta.transaction.Transactional;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
@Slf4j
@Transactional
public class ProductService {

    ProductRepository productRepository;
    ProductMapper productMapper;
    CategoryRepository categoryRepository;
    ProductVariantMapper productVariantMapper;
    ColorRepository colorRepository;
    MappingService mappingService;

    @PreAuthorize("hasRole('ADMIN')")
    public ProductResponse createProduct(ProductCreateRequest request) {
        if (productRepository.findByName(request.getName()).isPresent()) {
            throw new AppException(ErrorCode.PRODUCT_ALREADY_EXISTS);
        }

        Category category = categoryRepository.findById(request.getCategoryId())
                .orElseThrow(() -> new AppException(ErrorCode.CATEGORY_NOT_FOUND));

        Product product = productMapper.toProduct(request);
        product.setCategory(category);

        if (request.getVariants() != null) {
            for (var v : request.getVariants()) {
                ProductVariant variant = productVariantMapper.toProductVariant(v);
                if (v.getColorId() != null) {
                    variant.setColor(
                            colorRepository.findById(v.getColorId())
                                    .orElseThrow(() -> new AppException(ErrorCode.COLOR_NOT_FOUND))
                    );
                }
                product.addVariant(variant);
            }
        }

        if (request.getImages() != null) {
            for (var imgReq : request.getImages()) {
                Color color = colorRepository.findById(imgReq.getColorId())
                        .orElseThrow(() -> new AppException(ErrorCode.COLOR_NOT_FOUND));

                ProductImage image = ProductImage.builder()
                        .imageUrl(imgReq.getImageUrl())
                        .color(color)
                        .build();

                product.addImage(image);
            }
        }

        product.recalculatePrice();
        productRepository.save(product);

        return mappingService.toProductResponse(product);
    }

    @PreAuthorize("hasRole('ADMIN')")
    public List<ProductResponse> createListProduct(List<ProductCreateRequest> requests) {
        List<ProductResponse> responses = new ArrayList<>();
        for (ProductCreateRequest request : requests) {
            responses.add(createProduct(request));
        }
        return responses;
    }

    @PreAuthorize("hasRole('ADMIN')")
    public ProductResponse updateProduct(ProductUpdateRequest request, String productId) {

        Product product = productRepository.findById(productId)
                .orElseThrow(() -> new AppException(ErrorCode.PRODUCT_NOT_FOUND));

        if (request.getCategoryId() != null) {
            Category category = categoryRepository.findById(request.getCategoryId())
                    .orElseThrow(() -> new AppException(ErrorCode.CATEGORY_NOT_FOUND));
            product.setCategory(category);
        }

        productMapper.updateProduct(product, request);

        if (request.getVariants() != null) {
            product.getVariants().clear();
            for (var v : request.getVariants()) {
                ProductVariant variant = productVariantMapper.toProductVariant(v);
                if (v.getColorId() != null) {
                    variant.setColor(
                            colorRepository.findById(v.getColorId())
                                    .orElseThrow(() -> new AppException(ErrorCode.COLOR_NOT_FOUND))
                    );
                }
                product.addVariant(variant);
            }
        }

        if (request.getImages() != null) {
            product.getImages().clear();
            for (var imgReq : request.getImages()) {
                Color color = colorRepository.findById(imgReq.getColorId())
                        .orElseThrow(() -> new AppException(ErrorCode.COLOR_NOT_FOUND));

                ProductImage image = ProductImage.builder()
                        .imageUrl(imgReq.getImageUrl())
                        .color(color)
                        .build();

                product.addImage(image);
            }
        }

        product.recalculatePrice();
        productRepository.save(product);

        return mappingService.toProductResponse(product);
    }

    public void deleteProduct(String productId) {
        Product product = productRepository.findById(productId)
                .orElseThrow(() -> new AppException(ErrorCode.PRODUCT_NOT_FOUND));
        productRepository.delete(product);
    }

    public ProductResponse getProduct(String productId) {
        Product product = productRepository.findById(productId)
                .orElseThrow(() -> new AppException(ErrorCode.PRODUCT_NOT_FOUND));
        return mappingService.toProductResponse(product);
    }

    public PageResponse<ProductListResponse> getProducts(int page, int size, String sortField, String direction) {
        Sort sort = Sort.by(
                direction.equalsIgnoreCase("DESC") ? Sort.Direction.DESC : Sort.Direction.ASC,
                sortField
        );
        Pageable pageable = PageRequest.of(page, size, sort);

        var pageData = productRepository.getProductList(pageable);

        return PageResponse.<ProductListResponse>builder()
                .currentPage(page)
                .pageSize(pageData.getSize())
                .totalPage(pageData.getTotalPages())
                .totalElements(pageData.getTotalElements())
                .data(pageData.getContent())
                .build();
    }

    public PageResponse<ProductListResponse> getProductByCategory(int page, int size, String sortField, String direction, String category) {
        Sort sort = Sort.by(direction.equalsIgnoreCase("DESC") ? Sort.Direction.DESC : Sort.Direction.ASC, sortField);
        Pageable pageable = PageRequest.of(page, size, sort);

        var pageData = productRepository.getProductListByCategory(category, pageable);

        return PageResponse.<ProductListResponse>builder()
                .currentPage(page)
                .pageSize(pageData.getSize())
                .totalPage(pageData.getTotalPages())
                .totalElements(pageData.getTotalElements())
                .data(pageData.getContent())
                .build();
    }

}