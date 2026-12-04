"use strict";

window.onload = principal;

function principal() {

    console.log("Rials 365 iniciado");

    comprobarConexion();

}

// async permite realizar operaciones asincronas dentro de la funcion
async function comprobarConexion() {

    // await espera a que supabase responda antes de continuar
    // data contiene los registros obtenidos y error los posibles errores
    const { data, error } = await clienteSupabase
        .from("usuarios")
        .select("id, nombre"); // equivale a:
                                // SELECT id, nombre FROM public.usuarios;

    // comprobamos si se ha producido algun error
    if (error) {
        console.log("Respuesta de Supabase:", error);
    } else {
        console.log("Usuarios obtenidos:", data);
    }

}