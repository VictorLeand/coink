package com.mapper;

import com.dto.UsuarioDto;
import com.exception.JsonConversionException;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Component;
import tools.jackson.databind.ObjectMapper;

@Component
@AllArgsConstructor
public class Mapper {

    private final ObjectMapper objectMapper;

    public String toJson(UsuarioDto dto) {
        try {
            return objectMapper.writeValueAsString(dto);
        } catch (JsonConversionException e) {
            throw new JsonConversionException("Error convirtiendo el usuario a JSON", e);
        }
    }
}
