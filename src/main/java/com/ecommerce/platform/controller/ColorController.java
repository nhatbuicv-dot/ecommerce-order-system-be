package com.ecommerce.platform.controller;

import com.ecommerce.platform.dto.request.ColorRequest;
import com.ecommerce.platform.dto.response.ApiResponse;
import com.ecommerce.platform.dto.response.ColorResponse;
import com.ecommerce.platform.service.ColorService;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/colors")
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
public class ColorController {

    ColorService colorService;

    @GetMapping
    public ApiResponse<List<ColorResponse>> getAll() {
        return ApiResponse.<List<ColorResponse>>builder()
                .result(colorService.getAllColors())
                .build();
    }

    @GetMapping("/{id}")
    public ApiResponse<ColorResponse> getById(@PathVariable String id) {
        return ApiResponse.<ColorResponse>builder()
                .result(colorService.getColorById(id))
                .build();
    }

    @PostMapping
    public ApiResponse<ColorResponse> create(@RequestBody ColorRequest request) {
        return ApiResponse.<ColorResponse>builder()
                .result(colorService.createColor(request))
                .build();
    }

    @PutMapping("/{id}")
    public ApiResponse<ColorResponse> update(@PathVariable String id, @RequestBody ColorRequest request) {
        return ApiResponse.<ColorResponse>builder()
                .result(colorService.updateColor(id, request))
                .build();
    }

    @DeleteMapping("/{id}")
    public ApiResponse<Void> delete(@PathVariable String id) {
        colorService.deleteColor(id);
        return ApiResponse.<Void>builder().build();
    }
}