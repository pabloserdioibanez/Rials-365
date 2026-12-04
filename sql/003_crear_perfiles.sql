-- creamos una funcion que genera el perfil de un nuevo usuario
CREATE FUNCTION privado.crear_perfil()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER -- Ejecuta la función con los permisos de su propietario --
SET search_path = ''
AS $$
BEGIN

    -- insertamos el usuario en nuestra tabla de perfiles
    INSERT INTO public.usuarios (id, nombre)
    VALUES (
        NEW.id,
                -- || era pa concatenar chavos, por si alguno no se acuerda o se piensa que es un OR--
        'Rial_' || LEFT(NEW.id::TEXT, 25) --Obtiene los primeros 25 caracteres--
    );

    -- devolvemos el registro que ha activado el trigger
    RETURN NEW;

END;
$$;


-- impedimos que los usuarios ejecuten directamente la funcion
REVOKE ALL ON FUNCTION privado.crear_perfil()
FROM PUBLIC, anon, authenticated;


-- creamos el trigger que se activa al crear una cuenta
CREATE TRIGGER crear_perfil_usuario
AFTER INSERT ON auth.users
FOR EACH ROW
EXECUTE FUNCTION privado.crear_perfil();