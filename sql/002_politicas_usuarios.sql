-- creamos un esquema privado para las funciones internas
CREATE SCHEMA IF NOT EXISTS privado;

-- funcion que comprueba si el usuario pertenece al grupo
CREATE FUNCTION privado.es_miembro()
RETURNS BOOLEAN
LANGUAGE SQL
STABLE -- Indica que la función no modifica datos y puede mantener su resultado durante una consulta --
SECURITY DEFINER -- Ejecuta la función con los permisos de su propietario --
SET search_path = '' -- Evita resolver objetos desde esquemas inesperados --
AS $$
    SELECT EXISTS ( -- Comprueba si existe algún registro --
        SELECT 1
        FROM public.usuarios
        WHERE id = auth.uid() -- Devuelve el UUID del usuario que ha iniciado sesión --
    );
$$;

-- restringimos el acceso a la funcion
REVOKE ALL ON FUNCTION privado.es_miembro() FROM PUBLIC, anon, authenticated;

-- permitimos que los usuarios autenticados utilicen la funcion
GRANT USAGE ON SCHEMA privado TO authenticated;
GRANT EXECUTE ON FUNCTION privado.es_miembro() TO authenticated;


-- permitimos consultar los perfiles
GRANT SELECT ON public.usuarios TO authenticated;

-- permitimos modificar solamente el nombre y el avatar
GRANT UPDATE (nombre, avatar) ON public.usuarios TO authenticated;


-- politica para consultar los perfiles del grupo
CREATE POLICY consultar_usuarios
ON public.usuarios
FOR SELECT
TO authenticated
USING (
    (SELECT privado.es_miembro())
);


-- politica para modificar el perfil propio
CREATE POLICY modificar_perfil_propio
ON public.usuarios
FOR UPDATE
TO authenticated
USING (
    id = (SELECT auth.uid())
)
WITH CHECK (
    id = (SELECT auth.uid())
);