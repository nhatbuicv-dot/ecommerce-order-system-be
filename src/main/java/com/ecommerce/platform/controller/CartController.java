package com.ecommerce.platform.controller;

import com.ecommerce.platform.dto.response.ApiResponse;
import com.ecommerce.platform.dto.response.CartItemResponse;
import com.ecommerce.platform.dto.response.CartResponse;
import com.ecommerce.platform.service.CartItemService;
import com.ecommerce.platform.service.CartService;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/cart")
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
@Slf4j
public class CartController {

    CartService cartService;
    private final CartItemService cartItemService;

    @GetMapping
    ApiResponse<CartResponse> getCart() {
        return ApiResponse.<CartResponse>builder()
                .result(cartService.getCart())
                .build();
    }

    @DeleteMapping("{cartItemId}")
    ApiResponse<Void> deleteCart(@PathVariable String cartItemId) {
        cartItemService.deleteCartItem(cartItemId);
        return ApiResponse.<Void>builder()
                .build();
    }
}
