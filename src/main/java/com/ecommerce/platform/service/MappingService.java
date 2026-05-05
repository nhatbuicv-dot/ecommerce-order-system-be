package com.ecommerce.platform.service;

import com.ecommerce.platform.dto.response.*;
import com.ecommerce.platform.entity.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class MappingService {
    public ProductColorVariantResponse toColorResponse(Color color) {
        if (color == null) return null;
        return ProductColorVariantResponse.builder()
                .hex(color.getHex())
                .build();
    }

    public ProductImageResponse toImageResponse(ProductImage img) {
        return ProductImageResponse.builder()
                .id(img.getId())
                .imageUrl(img.getImageUrl())
                .build();
    }

    public List<ProductImageResponse> toImageResponses(List<ProductImage> allImages, Color color) {
        if (allImages == null || color == null || color.getId() == null) return Collections.emptyList();
        return allImages.stream()
                .filter(img -> img.getColor() != null && color.getId().equals(img.getColor().getId()))
                .map(this::toImageResponse)
                .toList();
    }

    public ProductResponse toProductResponse(Product product) {

        List<ProductColorVariantResponse> variants = null;

        if (product.getVariants() != null) {
            Map<String, List<ProductVariant>> groupedByColor = product.getVariants().stream()
                    .filter(v -> v.getColor() != null)
                    .collect(Collectors.groupingBy(v -> v.getColor().getId()));

            variants = groupedByColor.values().stream()
                    .map(colorVariants -> {
                        Color color = colorVariants.get(0).getColor();

                        List<SizeResponse> sizes = colorVariants.stream()
                                .map(v -> SizeResponse.builder()
                                        .id(v.getId())
                                        .size(v.getSize())
                                        .price(v.getPrice())
                                        .quantity(v.getQuantity())
                                        .build())
                                .toList();

                        return ProductColorVariantResponse.builder()
                                .hex(color.getHex())
                                .images(toImageResponses(product.getImages(), color))
                                .sizes(sizes)
                                .build();
                    })
                    .toList();
        }

        return ProductResponse.builder()
                .id(product.getId())
                .name(product.getName())
                .brand(product.getBrand())
                .description(product.getDescription())
                .minPrice(product.getMinPrice())
                .maxPrice(product.getMaxPrice())
                .variants(variants)
                .build();
    }

    public CartItemResponse toCartItemResponse(CartItem cartItem) {
        ProductVariant variant = cartItem.getProductVariant();
        List<ProductImage> allImages = (variant.getProduct() != null && variant.getProduct().getImages() != null)
                ? variant.getProduct().getImages()
                : Collections.emptyList();

        return CartItemResponse.builder()
                .id(cartItem.getId())
                .quantity(cartItem.getQuantity())
                .productVariantId(variant.getId())
                .color(toColorResponse(variant.getColor()))
                .size(variant.getSize())
                .price(variant.getPrice())
                .images(toImageResponses(allImages, variant.getColor()))
                .build();
    }

    public ProductVariantResponse toVariantResponse(ProductVariant variant, List<ProductImage> allImages) {
        return ProductVariantResponse.builder()
                .id(variant.getId())
                .color(toColorResponse(variant.getColor()))
                .size(variant.getSize())
                .price(variant.getPrice())
                .quantity(variant.getQuantity())
                .images(toImageResponses(allImages, variant.getColor()))
                .build();
    }

    public List<ProductVariantResponse> toVariantResponses(List<ProductVariant> variants, List<ProductImage> allImages) {
        return variants.stream()
                .map(variant -> ProductVariantResponse.builder()
                        .id(variant.getId())
                        .color(toColorResponse(variant.getColor()))
                        .size(variant.getSize())
                        .price(variant.getPrice())
                        .quantity(variant.getQuantity())
                        .images(toImageResponses(allImages, variant.getColor()))
                        .build()
                )
                .toList();
    }


    public PaymentResponse toPaymentResponse(Payment payment, String redirectUrl) {
        return PaymentResponse.builder()
                .paymentId(payment.getId())
                .orderId(payment.getOrder().getId())
                .provider(payment.getProvider())
                .status(payment.getStatus())
                .amount(payment.getAmount())
                .currency(payment.getCurrency())
                .redirectUrl(redirectUrl)
                .providerTransactionId(payment.getProviderTransactionId())
                .failureCode(payment.getFailureCode())
                .failureMessage(payment.getFailureMessage())
                .createdAt(payment.getCreatedAt())
                .updatedAt(payment.getUpdatedAt())
                .build();
    }
}