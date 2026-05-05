package com.ecommerce.platform.controller;

import com.ecommerce.platform.dto.response.*;
import com.ecommerce.platform.enums.OrderStatus;
import com.ecommerce.platform.service.AdminService;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.*;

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
    public ApiResponse<PageResponse<OrderListResponse>> getOrders(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(required = false) OrderStatus status
    ) {
        PageResponse<OrderListResponse> response;
        if (status != null) {
            response = adminService.getListOrder(page, size, status);
        } else {
            response = adminService.getAllOrder(page, size);
        }

        return ApiResponse.<PageResponse<OrderListResponse>>builder()
                .result(response)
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
