package com.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class UsuarioDto {

    private Integer idUsuario;

    @NotBlank(message = "nombre es obligatorio")
    @Size(max = 100, message = "nombre máximo 100 caracteres")
    private String nombre;

    @NotBlank(message = "Telefono es obligatorio")
    @Pattern(regexp = "^[0-9+]{7,15}$", message = "telefono inválido (7-15 dígitos, puede incluir +)")
    private String telefono;

    @NotBlank(message = "País es obligatorio")
    @Size(max = 60)
    private String pais;

    @NotBlank(message = "Departamento es obligatorio")
    @Size(max = 60)
    private String departamento;

    @NotBlank(message = "Municipio es obligatorio")
    @Size(max = 60)
    private String municipio;

    @NotBlank(message = "Dirección es obligatoria")
    @Size(max = 200)
    private String direccion;
}

