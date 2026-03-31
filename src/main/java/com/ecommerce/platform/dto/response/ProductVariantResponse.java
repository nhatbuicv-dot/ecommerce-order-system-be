package com.ecommerce.platform.dto.response;

import com.ecommerce.platform.entity.Color;
import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.*;
import lombok.experimental.FieldDefaults;

import java.util.List;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE)
public class ProductVariantResponse {
     String id;
     ProductColorVariantResponse color;
     String size;
     double price;
     int quantity;
     List<ProductImageResponse> images;
}