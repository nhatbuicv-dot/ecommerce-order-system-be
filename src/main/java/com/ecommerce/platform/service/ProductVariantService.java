package com.ecommerce.platform.service;

import com.ecommerce.platform.dto.request.ProductVariantCreateRequest;
import com.ecommerce.platform.dto.response.ProductVariantResponse;
import com.ecommerce.platform.entity.Color;
import com.ecommerce.platform.entity.Product;
import com.ecommerce.platform.entity.ProductImage;
import com.ecommerce.platform.entity.ProductVariant;
import com.ecommerce.platform.exception.AppException;
import com.ecommerce.platform.exception.ErrorCode;
import com.ecommerce.platform.mapper.ProductVariantMapper;
import com.ecommerce.platform.repository.ColorRepository;
import com.ecommerce.platform.repository.ProductRepository;
import com.ecommerce.platform.repository.ProductVariantRepository;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
@Slf4j
public class ProductVariantService {

    ProductRepository productRepository;
    ProductVariantRepository productVariantRepository;
    ProductVariantMapper productVariantMapper;
    ColorRepository colorRepository;
    MappingService mappingService;

    @PreAuthorize("hasRole('ADMIN')")
    public ProductVariantResponse createProductVariant(ProductVariantCreateRequest request, String productId) {

        Product product = productRepository.findById(productId)
                .orElseThrow(() -> new AppException(ErrorCode.PRODUCT_NOT_FOUND));

        Color color = colorRepository.findById(request.getColorId())
                .orElseThrow(() -> new AppException(ErrorCode.COLOR_NOT_FOUND));

        ProductVariant productVariant = productVariantMapper.toProductVariant(request);
        productVariant.setColor(color);
        productVariant.setProduct(product);
        productVariantRepository.save(productVariant);

        if (request.getImageUrls() != null) {
            for (String url : request.getImageUrls()) {
                ProductImage image = ProductImage.builder()
                        .imageUrl(url)
                        .color(color)
                        .build();
                product.addImage(image);
            }
            productRepository.save(product);
        }

        product = productRepository.findById(productId)
                .orElseThrow(() -> new AppException(ErrorCode.PRODUCT_NOT_FOUND));

        return mappingService.toVariantResponse(productVariant, product.getImages());
    }

    @PreAuthorize("hasRole('ADMIN')")
    public ProductVariantResponse updateProductVariant(ProductVariantCreateRequest request, String productVariantId) {

        ProductVariant productVariant = productVariantRepository.findById(productVariantId)
                .orElseThrow(() -> new AppException(ErrorCode.PRODUCT_VARIANT_NOT_FOUND));

        productVariantMapper.updateProductVariant(productVariant, request);

        if (request.getColorId() != null) {
            Color color = colorRepository.findById(request.getColorId())
                    .orElseThrow(() -> new AppException(ErrorCode.COLOR_NOT_FOUND));
            productVariant.setColor(color);
        }

        productVariantRepository.save(productVariant);

        Product product = productRepository.findById(productVariant.getProduct().getId())
                .orElseThrow(() -> new AppException(ErrorCode.PRODUCT_NOT_FOUND));

        return mappingService.toVariantResponse(productVariant, product.getImages());
    }

    @PreAuthorize("hasRole('ADMIN')")
    public void deleteProductVariant(String productVariantId) {
        productVariantRepository.deleteById(productVariantId);
    }

    public ProductVariantResponse getProductVariant(String productVariantId) {
        ProductVariant productVariant = productVariantRepository.findById(productVariantId)
                .orElseThrow(() -> new AppException(ErrorCode.PRODUCT_VARIANT_NOT_FOUND));

        Product product = productRepository.findById(productVariant.getProduct().getId())
                .orElseThrow(() -> new AppException(ErrorCode.PRODUCT_NOT_FOUND));

        return mappingService.toVariantResponse(productVariant, product.getImages());
    }

    public List<ProductVariantResponse> getProductVariantByProductId(String productId) {
        Product product = productRepository.findById(productId)
                .orElseThrow(() -> new AppException(ErrorCode.PRODUCT_NOT_FOUND));

        List<ProductVariant> productVariant = productVariantRepository.findAllByProductId(productId);
        if (productVariant.isEmpty()) {
            throw new AppException(ErrorCode.PRODUCT_NOT_FOUND);
        }

        return mappingService.toVariantResponses(productVariant, product.getImages());

    }
}