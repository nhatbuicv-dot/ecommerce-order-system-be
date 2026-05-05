package com.ecommerce.platform.service;

import com.ecommerce.platform.dto.request.ColorRequest;
import com.ecommerce.platform.dto.response.ColorResponse;
import com.ecommerce.platform.entity.Color;
import com.ecommerce.platform.exception.AppException;
import com.ecommerce.platform.exception.ErrorCode;
import com.ecommerce.platform.mapper.ColorMapper;
import com.ecommerce.platform.repository.ColorRepository;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
@Slf4j
public class ColorService {

    ColorRepository colorRepository;
    ColorMapper colorMapper;

    @PreAuthorize("hasRole('ADMIN')")
    public ColorResponse createColor(ColorRequest request) {
        if (colorRepository.existsByName(request.getName())) {
            throw new AppException(ErrorCode.COLOR_ALREADY_EXISTS);
        }

        Color color = colorMapper.toColor(request);
        color = colorRepository.save(color);

        return colorMapper.toColorResponse(color);
    }

    @PreAuthorize("hasRole('ADMIN')")
    public ColorResponse updateColor(String id, ColorRequest request) {
        Color color = colorRepository.findById(id)
                .orElseThrow(() -> new AppException(ErrorCode.COLOR_NOT_FOUND));

        if (!color.getName().equals(request.getName()) &&
                colorRepository.existsByName(request.getName())) {
            throw new AppException(ErrorCode.COLOR_ALREADY_EXISTS);
        }

        colorMapper.updateColor(color, request);
        color = colorRepository.save(color);

        return colorMapper.toColorResponse(color);
    }

    @PreAuthorize("hasRole('ADMIN')")
    public void deleteColor(String id) {
        if (!colorRepository.existsById(id)) {
            throw new AppException(ErrorCode.COLOR_NOT_FOUND);
        }
        colorRepository.deleteById(id);
    }

    public List<ColorResponse> getAllColors() {
        return colorRepository.findAll().stream()
                .map(colorMapper::toColorResponse)
                .toList();
    }

    public ColorResponse getColorById(String id) {
        Color color = colorRepository.findById(id)
                .orElseThrow(() -> new AppException(ErrorCode.COLOR_NOT_FOUND));
        return colorMapper.toColorResponse(color);
    }
}