package com.ecommerce.platform.mapper;

import com.ecommerce.platform.dto.request.ColorRequest;
import com.ecommerce.platform.dto.response.ColorResponse;
import com.ecommerce.platform.entity.Color;
import org.mapstruct.Mapper;
import org.mapstruct.MappingTarget;

@Mapper(componentModel = "spring")
public interface ColorMapper {
    Color toColor (ColorRequest colorRequest);

    ColorResponse toColorResponse(Color color);

    void updateColor(@MappingTarget Color color, ColorRequest request);

}
