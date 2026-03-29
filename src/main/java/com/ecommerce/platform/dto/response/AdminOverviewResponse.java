package com.ecommerce.platform.dto.response;

import lombok.*;
import lombok.experimental.FieldDefaults;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE)
public class AdminOverviewResponse {
    Long totalCustomers;
    Double customersChangePercent;

    Double totalRevenue;
    Double revenueChangePercent;   // so với tháng trước

    Long totalOrders;
    Double ordersChangePercent;

    Long totalProducts;
}

// các thẻ hiện thông số ( tổng , tăng trưởng )