package com.ecommerce.platform.dto.response;

import com.ecommerce.platform.entity.ShippingAddress;
import com.ecommerce.platform.enums.OrderStatus;
import lombok.*;
import lombok.experimental.FieldDefaults;

import java.time.Instant;
import java.time.LocalDateTime;
import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@FieldDefaults(level = AccessLevel.PRIVATE)
public class OrderListResponse {
    String id;
    String userName;
    Instant createdAt;
    OrderStatus status;
    Double total;
}
