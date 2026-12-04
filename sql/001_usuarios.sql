-- creamos la tabla de usuarios de la aplicacion
CREATE TABLE public.usuarios (

    -- id vinculado al usuario de supabase del .auth
    id UUID PRIMARY KEY REFERENCES auth.users(id),

    -- nombre que se mostrara en la aplicacion
    nombre VARCHAR(30) NOT NULL UNIQUE,

    -- ruta de la foto de perfil, puede estar vacia
    avatar TEXT,

    -- todos los usuarios empiezan siendo miembros
    rol TEXT NOT NULL DEFAULT 'miembro',

    -- solo permitimos estos dos tipos de roles
    CONSTRAINT rol_valido CHECK (rol IN ('miembro', 'admin')),

    -- fecha de creacion generada por el servidor para evitar ratillas
    fecha_creacion TIMESTAMPTZ NOT NULL DEFAULT NOW()

);

-- activamos la seguridad a nivel de filas
ALTER TABLE public.usuarios ENABLE ROW LEVEL SECURITY;

-- retiramos los permisos de acceso desde el cliente
REVOKE ALL ON TABLE public.usuarios FROM PUBLIC, anon, authenticated;