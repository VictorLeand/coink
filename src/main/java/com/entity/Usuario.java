package com.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "usuario")
@NamedStoredProcedureQuery(
        name = "Usuario.spRegistrar",
        procedureName = "sp_registrar_usuario",
        parameters = {
                @StoredProcedureParameter(mode = ParameterMode.IN, name = "p_usuario", type = String.class),
                @StoredProcedureParameter(mode = ParameterMode.OUT, name = "p_id_usuario", type = Integer.class)
        }
)
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Usuario {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_usuario")
    private Integer idUsuario;

    @Column(nullable = false, length = 100)
    private String nombre;

    @Column(nullable = false, length = 20)
    private String telefono;

    @Column(nullable = false, length = 60)
    private String pais;

    @Column(nullable = false, length = 60)
    private String departamento;

    @Column(nullable = false, length = 60)
    private String municipio;

    @Column(nullable = false, length = 200)
    private String direccion;
}