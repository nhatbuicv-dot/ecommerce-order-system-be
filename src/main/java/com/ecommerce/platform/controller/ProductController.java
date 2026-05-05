package com.ecommerce.platform.controller;

import com.ecommerce.platform.dto.request.ProductCreateRequest;
import com.ecommerce.platform.dto.request.ProductUpdateRequest;
import com.ecommerce.platform.dto.response.*;
import com.ecommerce.platform.service.ProductService;
import com.ecommerce.platform.service.ProductVariantService;
import jakarta.validation.Valid;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/product")
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
@Slf4j
public class ProductController {

    ProductService productService;
    private final ProductVariantService productVariantService;

    // ─── Public ──────────────────────────────────────────────────

    @GetMapping("/list")
    public ApiResponse<PageResponse<ProductListResponse>> getAll(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(defaultValue = "name") String sortField,
            @RequestParam(defaultValue = "ASC") String direction
    ) {
        return ApiResponse.<PageResponse<ProductListResponse>>builder()
                .result(productService.getProducts(page, size, sortField, direction))
                .build();
    }

    @GetMapping("/list/{category}")
    public ApiResponse<PageResponse<ProductListResponse>> getByCategory(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(defaultValue = "name") String sortField,
            @RequestParam(defaultValue = "ASC") String direction,
            @PathVariable String category
    ) {
        return ApiResponse.<PageResponse<ProductListResponse>>builder()
                .result(productService.getProductByCategory(page, size, sortField, direction, category))
                .build();
    }

    @GetMapping("/{productId}")
    ApiResponse<ProductResponse> getById(@PathVariable String productId) {
        return ApiResponse.<ProductResponse>builder()
                .result(productService.getProduct(productId))
                .build();
    }

    @GetMapping("/{productId}/variants")
    public ApiResponse<List<ProductVariantResponse>> getProductVariants(
            @PathVariable String productId) {

        return ApiResponse.<List<ProductVariantResponse>>builder()
                .result(productVariantService.getProductVariantByProductId(productId))
                .build();
    }

    // ─── Admin ───────────────────────────────────────────────────

    @PostMapping
    ApiResponse<ProductResponse> create(@RequestBody ProductCreateRequest request) {
        return ApiResponse.<ProductResponse>builder()
                .result(productService.createProduct(request))
                .build();
    }

    @PostMapping("/list")
    ApiResponse<List<ProductResponse>> createBatch(@RequestBody List<ProductCreateRequest> requests) {
        return ApiResponse.<List<ProductResponse>>builder()
                .result(productService.createListProduct(requests))
                .build();
    }

    @PutMapping("/{productId}")
    ApiResponse<ProductResponse> update(
            @PathVariable String productId,
            @RequestBody @Valid ProductUpdateRequest request
    ) {
        return ApiResponse.<ProductResponse>builder()
                .result(productService.updateProduct(request, productId))
                .build();
    }

    @DeleteMapping("/{productId}")
    ApiResponse<String> delete(@PathVariable String productId) {
        productService.deleteProduct(productId);
        return ApiResponse.<String>builder()
                .result("Product has been deleted")
                .build();
    }
}