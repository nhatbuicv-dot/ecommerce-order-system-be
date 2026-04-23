package com.ecommerce.platform.service;

import com.ecommerce.platform.configuration.SecurityUtils;
import com.ecommerce.platform.dto.request.CartItemRequest;
import com.ecommerce.platform.dto.response.CartItemResponse;
import com.ecommerce.platform.entity.Cart;
import com.ecommerce.platform.entity.CartItem;
import com.ecommerce.platform.entity.User;
import com.ecommerce.platform.exception.AppException;
import com.ecommerce.platform.exception.ErrorCode;
import com.ecommerce.platform.mapper.CartItemMapper;
import com.ecommerce.platform.repository.CartItemRepository;
import com.ecommerce.platform.repository.CartRepository;
import com.ecommerce.platform.repository.ProductVariantRepository;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
@Slf4j
public class CartItemService {

    ProductVariantRepository productVariantRepository;
    CartItemMapper cartItemMapper;
    CartItemRepository cartItemRepository;
    CartRepository cartRepository;
    SecurityUtils securityUtils;
    MappingService mappingService;

    @Transactional
    public CartItemResponse upsertCartItem(CartItemRequest request) {
        var productVariant = productVariantRepository.findById(request.getProductVariantId())
                .orElseThrow(() -> new AppException(ErrorCode.PRODUCT_VARIANT_NOT_FOUND));

        User user = securityUtils.getCurrentUser();

        Cart cart = cartRepository.findByUserId(user.getId())
                .orElseGet(() -> {
                    Cart newCart = new Cart();
                    newCart.setUser(user);
                    return cartRepository.save(newCart);
                });

        CartItem existing = cartItemRepository
                .findByCartIdAndProductVariantId(cart.getId(), request.getProductVariantId())
                .orElse(null);

        if (existing != null) {
            existing.setQuantity(request.getQuantity());

            CartItem saved = cartItemRepository.save(existing);
            return mappingService.toCartItemResponse(saved);
        }

        CartItem cartItem = cartItemMapper.toCartItem(request);
        cartItem.setProductVariant(productVariant);
        cartItem.setCart(cart);

        CartItem saved = cartItemRepository.save(cartItem);
        return mappingService.toCartItemResponse(saved);
    }

    @Transactional
    public void deleteCartItem(String cartItemId) {

        CartItem cartItem = cartItemRepository.findById(cartItemId)
                .orElseThrow(() -> new AppException(ErrorCode.CART_ITEM_NOT_FOUND));

        User currentUser = securityUtils.getCurrentUser();

        if (!cartItem.getCart().getUser().getId().equals(currentUser.getId())) {
            throw new AppException(ErrorCode.UNAUTHORIZED);
        }

        cartItemRepository.delete(cartItem);
    }
}