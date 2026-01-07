Query prueba tecnica punto 1, postgres

Creación del esquema de base de datos
CREATE SCHEMA aplicacion;


Tablas paramétricas
Tabla pais
CREATE TABLE aplicacion.pais (id_pais SERIAL PRIMARY KEY, nombre VARCHAR(100) NOT NULL);

Stored Procedures
crear pais
CREATE OR REPLACE PROCEDURE aplicacion.crear_pais(p_nombre VARCHAR)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO aplicacion.pais (nombre)
    VALUES (p_nombre);
END;
$$;

actualizar pais
CREATE OR REPLACE PROCEDURE aplicacion.actualizar_pais(p_id_pais INTEGER, p_nombre VARCHAR)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE aplicacion.pais SET nombre = p_nombre WHERE id_pais = p_id_pais;
END;
$$;

eliminar pais
CREATE OR REPLACE PROCEDURE aplicacion.eliminar_pais(p_id_pais INTEGER)
LANGUAGE plpgsql
AS $$
BEGIN
    DELETE FROM aplicacion.pais WHERE id_pais = p_id_pais;
END;
$$;



Tabla departamento
CREATE TABLE aplicacion.departamento (id_departamento SERIAL PRIMARY KEY, nombre VARCHAR(100) NOT NULL, 
id_pais INTEGER NOT NULL, FOREIGN KEY (id_pais) REFERENCES aplicacion.pais(id_pais));


Stored Procedures
crear departamento
CREATE OR REPLACE PROCEDURE aplicacion.crear_departamento(p_nombre VARCHAR, p_id_pais INTEGER)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO aplicacion.departamento (nombre, id_pais)
    VALUES (p_nombre, p_id_pais);
END;
$$;

actualizar departamento
CREATE OR REPLACE PROCEDURE aplicacion.actualizar_departamento(p_id_departamento INTEGER, p_nombre VARCHAR,
    p_id_pais INTEGER)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE aplicacion.departamento SET nombre = p_nombre, id_pais = p_id_pais WHERE id_departamento = p_id_departamento;
END;
$$;

eliminar departamento
CREATE OR REPLACE PROCEDURE aplicacion.eliminar_departamento(p_id_departamento INTEGER)
LANGUAGE plpgsql
AS $$
BEGIN
    DELETE FROM aplicacion.departamento WHERE id_departamento = p_id_departamento;
END;
$$;

Tabla municipio
CREATE TABLE aplicacion.municipio (id_municipio SERIAL PRIMARY KEY, nombre VARCHAR(100) NOT NULL, 
id_departamento INTEGER NOT NULL, FOREIGN KEY (id_departamento) REFERENCES aplicacion.departamento(id_departamento));

Stored Procedures
crear municipio
CREATE OR REPLACE PROCEDURE aplicacion.crear_municipio(p_nombre VARCHAR, p_id_departamento INTEGER)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO aplicacion.municipio (nombre, id_departamento)
    VALUES (p_nombre, p_id_departamento);
END;
$$;

actualizar municipio
CREATE OR REPLACE PROCEDURE aplicacion.actualizar_municipio(p_id_municipio INTEGER, p_nombre VARCHAR,
    p_id_departamento INTEGER)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE aplicacion.municipio SET nombre = p_nombre, id_departamento = p_id_departamento WHERE id_municipio = p_id_municipio;
END;
$$;

eliminar municipio
CREATE OR REPLACE PROCEDURE aplicacion.eliminar_municipio(p_id_municipio INTEGER)
LANGUAGE plpgsql
AS $$
BEGIN
    DELETE FROM aplicacion.municipio WHERE id_municipio = p_id_municipio;
END;
$$;

Tabla principal de usuarios
CREATE TABLE aplicacion.usuario (id_usuario SERIAL PRIMARY KEY, nombre VARCHAR(150) NOT NULL, telefono VARCHAR(20),
direccion VARCHAR(200), id_municipio INTEGER NOT NULL, FOREIGN KEY (id_municipio) REFERENCES aplicacion.municipio(id_municipio));  


Stored Procedures
crear usuario
CREATE OR REPLACE PROCEDURE aplicacion.crear_usuario(p_nombre VARCHAR, p_telefono VARCHAR, p_direccion VARCHAR,
p_id_municipio INTEGER)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO aplicacion.usuario (nombre, telefono, direccion, id_municipio)
    VALUES (p_nombre, p_telefono, p_direccion, p_id_municipio);
END;
$$;

actualizar usuario
CREATE OR REPLACE PROCEDURE aplicacion.actualizar_usuario(p_id_usuario INTEGER, p_nombre VARCHAR, p_telefono VARCHAR,
    p_direccion VARCHAR, p_id_municipio INTEGER)   
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE aplicacion.usuario SET nombre = p_nombre, telefono = p_telefono, direccion = p_direccion,
        id_municipio = p_id_municipio WHERE id_usuario = p_id_usuario;
END;
$$;

eliminar usuario
CREATE OR REPLACE PROCEDURE aplicacion.eliminar_usuario(p_id_usuario INTEGER)
LANGUAGE plpgsql
AS $$
BEGIN
    DELETE FROM aplicacion.usuario WHERE id_usuario = p_id_usuario;
END;
$$;