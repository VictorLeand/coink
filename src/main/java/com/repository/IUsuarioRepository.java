package com.repository;


import com.entity.Usuario;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface IUsuarioRepository extends JpaRepository<Usuario, Integer> {

    @Procedure(name = "Usuario.spRegistrar")
    Integer registrar(@Param("p_usuario") String usuario);
}

