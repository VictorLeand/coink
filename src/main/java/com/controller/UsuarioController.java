package com.controller;

import com.dto.UsuarioDto;
import com.service.IUsuarioService;
import jakarta.validation.Valid;
import lombok.AllArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@Slf4j
@AllArgsConstructor
@RestController
@RequestMapping("/usuario")
public class UsuarioController {

    private final IUsuarioService usuarioService;

    @PostMapping
    public ResponseEntity<UsuarioDto> registrar(@Valid @RequestBody UsuarioDto usuario){
        log.info("Inicio de registro de usuario nombre= {}, telefono= {}",
                usuario.getNombre(), usuario.getTelefono());

        UsuarioDto respuesta = usuarioService.registrar(usuario);

        log.info("Usuario creado con id= {}", respuesta.getIdUsuario());

        return ResponseEntity.status(HttpStatus.CREATED).body(respuesta);
    }
}
