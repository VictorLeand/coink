CREATE PROCEDURE sp_registrar_usuario(
    IN  p_usuario TEXT,
    OUT p_id_usuario integer
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_usuario jsonb;
BEGIN
    v_usuario := p_usuario::jsonb;

    INSERT INTO usuario (nombre, telefono, pais, departamento, municipio, direccion)
    VALUES (
        v_usuario->>'nombre',
        v_usuario->>'telefono',
        v_usuario->>'pais',
        v_usuario->>'departamento',
        v_usuario->>'municipio',
        v_usuario->>'direccion'
    )
    RETURNING id_usuario INTO p_id_usuario;
END;
$$;

CALL sp_registrar_usuario(
  '{
    "nombre":"Nuevo Usuario",
    "telefono":"+573001112233",
    "pais":"Colombia",
    "departamento":"Antioquia",
    "municipio":"Medellín",
    "direccion":"Calle 10 # 20-30"
  }'::jsonb,
  NULL
);