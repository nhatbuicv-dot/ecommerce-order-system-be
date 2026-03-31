package com.ecommerce.platform.dto.request;

import com.ecommerce.platform.entity.Color;
import lombok.*;
import lombok.experimental.FieldDefaults;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@FieldDefaults(level = AccessLevel.PRIVATE)
public class ProductVariantCreateRequest {
    String colorId;
    String size;
    int quantity;
    double price;
    List<String> imageUrls;
}