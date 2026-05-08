package com.ecommerce.platform.controller;

import com.ecommerce.platform.dto.request.AuthenticationRequest;
import com.ecommerce.platform.dto.request.LogoutRequest;
import com.ecommerce.platform.dto.request.RefreshTokenRequest;
import com.ecommerce.platform.dto.response.ApiResponse;
import com.ecommerce.platform.dto.response.AuthenticationResponse;
import com.ecommerce.platform.service.AuthenticationService;
import com.nimbusds.jose.JOSEException;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpHeaders;
import org.springframework.http.ResponseCookie;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.text.ParseException;

@RestController
@RequestMapping("/auth")
@RequiredArgsConstructor
@Slf4j
public class AuthenticationController {
    private final AuthenticationService authenticationService;
    @Value("${jwt.refreshable-duration}")
    private long REFRESHABLE_DURATION;

    @PostMapping("/login")
    ResponseEntity<ApiResponse<AuthenticationResponse>> login(@RequestBody AuthenticationRequest authenticationRequest) throws JOSEException {
        AuthenticationResponse authenticationResponse = authenticationService.login(authenticationRequest);

        ResponseCookie cookie = ResponseCookie
                .from("refreshToken", authenticationResponse.getRefreshToken()) // Tạo cookie chứa refresh token
                .httpOnly(true) // Không cho JavaScript đọc cookie
                .secure(false) // User truy cập: http://shop.com => browser gửi cookie
                .sameSite("Lax")
                .path("/") // Áp dụng cho toàn bộ API
                .maxAge(REFRESHABLE_DURATION) // Thời gian sống của cookie
                .build();

        authenticationResponse.setRefreshToken(null);

        return ResponseEntity.ok()
                .header(HttpHeaders.SET_COOKIE, cookie.toString())
                .body(ApiResponse.<AuthenticationResponse>builder()
                        .result(authenticationResponse)
                        .build());
    }

    @PostMapping("/refresh")
    ResponseEntity<ApiResponse<AuthenticationResponse>> refresh(
            @CookieValue(value = "refreshToken", required = false) String refreshToken,
            HttpServletResponse response
    ) throws ParseException, JOSEException {

        if (refreshToken == null) {
            return ResponseEntity.status(401)
                    .body(ApiResponse.<AuthenticationResponse>builder()
                            .code(401)
                            .message("Refresh token không tồn tại")
                            .build());
        }

        RefreshTokenRequest request = new RefreshTokenRequest(refreshToken);
        AuthenticationResponse authResponse = authenticationService.refreshToken(request);

        ResponseCookie cookie = ResponseCookie
                .from("refreshToken", authResponse.getRefreshToken())
                .httpOnly(true)
                .secure(false)
                .path("/")
                .maxAge(REFRESHABLE_DURATION)
                .sameSite("Lax")
                .build();

        authResponse.setRefreshToken(null);


        return ResponseEntity.ok()
                .header(HttpHeaders.SET_COOKIE, cookie.toString())
                .body(ApiResponse.<AuthenticationResponse>builder()
                        .result(authResponse)
                        .build());
    }

    @PostMapping("/logout")
    ResponseEntity<ApiResponse<String>> logout(
            @CookieValue(value = "refreshToken", required = false) String refreshToken,
            HttpServletResponse response
    ) {
        if (refreshToken != null) {
            authenticationService.logout(new LogoutRequest(refreshToken));
        }

        // Xóa cookie
        ResponseCookie cookie = ResponseCookie.from("refreshToken", "")
                .httpOnly(true)
                .secure(false)
                .path("/")
                .maxAge(0)
                .sameSite("Lax")
                .build();

        response.addHeader(HttpHeaders.SET_COOKIE, cookie.toString());

        return ResponseEntity.ok()
                .body(ApiResponse.<String>builder()
                        .message("Logged out successfully")
                        .build());
    }
}