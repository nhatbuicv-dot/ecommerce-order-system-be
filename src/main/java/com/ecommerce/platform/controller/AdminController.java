package com.ecommerce.platform.controller;

import com.ecommerce.platform.dto.response.AdminOverviewResponse;
import com.ecommerce.platform.dto.response.ApiResponse;
import com.ecommerce.platform.dto.response.OrderListResponse;
import com.ecommerce.platform.dto.response.OrderResponse;
import com.ecommerce.platform.enums.OrderStatus;
import com.ecommerce.platform.service.AdminService;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;

@RestController
@RequestMapping("/admin")
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
@Slf4j
public class AdminController {
    AdminService adminService;

    @GetMapping("/dashboard")
    public ApiResponse<AdminOverviewResponse> getDashboard(
            @RequestParam(required = false) String startDate,  // yyyy-MM-dd
            @RequestParam(required = false) String endDate     // yyyy-MM-dd
    ) {
        return ApiResponse.<AdminOverviewResponse>builder()
                .result(adminService.getAdminOverview(startDate, endDate))
                .build();
    }

    @GetMapping("/orders")
    public ApiResponse<Page<OrderListResponse>> getOrders(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(required = false) OrderStatus status
    ) {
        if (status != null) {
            return ApiResponse.<Page<OrderListResponse>>builder()
                    .result(adminService.getListOrder(page, size, status))
                    .build();
        }
        return ApiResponse.<Page<OrderListResponse>>builder()
                .result(adminService.getAllOrder(page, size))
                .build();
    }

    @PostMapping("/orders/{orderId}/status")
    public ApiResponse<OrderResponse> updateOrderStatus(
            @PathVariable String orderId,
            @RequestParam OrderStatus status
    ) {
        return ApiResponse.<OrderResponse>builder()
                .result(adminService.updateStatusOrder(orderId, status))
                .build();
    }

}
