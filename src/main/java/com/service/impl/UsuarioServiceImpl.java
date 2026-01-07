package com.service.impl;

import com.dto.UsuarioDto;
import com.mapper.Mapper;
import com.repository.IUsuarioRepository;
import com.service.IUsuarioService;
import lombok.AllArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import tools.jackson.databind.ObjectMapper;

@Slf4j
@AllArgsConstructor
@Service
public class UsuarioServiceImpl implements IUsuarioService {

    private final IUsuarioRepository usuarioRepository;
    private final Mapper mapper;

    @Override
    public UsuarioDto registrar(UsuarioDto usuarioDto) {
        log.debug("Preparando registro de usuario");

        String json = mapper.toJson(usuarioDto);

        log.debug("Json generado para SP");

        Integer id = usuarioRepository.registrar(json);

        log.info("Usuario insertado correctamente con id= {}", id);

        usuarioDto.setIdUsuario(id);

        return usuarioDto;
    }
}
