"use strict";

// direccion de nuestro proyecto
const SUPABASE_URL = "https://vmupeawsbmhyfghcxlts.supabase.co";

// clave publica de supabase
const SUPABASE_KEY = "sb_publishable_rvJinJXhSOdl0QxhmEQ3dA_YLDz-R6R";

// creamos el cliente para comunicarnos con supabase
const clienteSupabase = window.supabase.createClient(
    SUPABASE_URL,
    SUPABASE_KEY
);