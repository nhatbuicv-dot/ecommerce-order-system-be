package com.ecommerce.platform.controller;

import com.ecommerce.platform.dto.response.AdminOverviewResponse;
import com.ecommerce.platform.dto.response.ApiResponse;
import com.ecommerce.platform.service.AdminService;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/admin")
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
@Slf4j
public class AdminController {

    private final AdminService adminService;

    @GetMapping("/overview")
    public ApiResponse<AdminOverviewResponse> overview() {
        return ApiResponse.<AdminOverviewResponse>builder()
                .result(adminService.getAdminOverview())
                .build();
    }
}
