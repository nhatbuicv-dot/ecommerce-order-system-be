package com.ecommerce.platform.dto.response;

import lombok.*;
import lombok.experimental.FieldDefaults;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@FieldDefaults(level = AccessLevel.PRIVATE)
public class CartItemResponse {
    String id ;
    int quantity ;
    String productVariantId;
    ProductColorVariantResponse color;
    String size;
    double price;
    List<ProductImageResponse> images;
}
