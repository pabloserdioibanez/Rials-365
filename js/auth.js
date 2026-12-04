"use strict";

window.onload = principal;

function principal() {

    // ejecutamos iniciarSesion cuando se envia el formulario
    document.getElementById("formLogin").onsubmit = iniciarSesion;

}

async function iniciarSesion(evento) {

    // evitamos que el formulario recargue la pagina
    evento.preventDefault();

    // recogemos los datos introducidos por el usuario
    const correo = document.getElementById("correo").value.trim();
    const contrasena = document.getElementById("contrasena").value;

    // obtenemos los elementos que vamos a modificar
    const mensaje = document.getElementById("mensaje");
    const boton = document.getElementById("btnLogin");

    // desactivamos el boton para evitar varios intentos simultaneos
    boton.disabled = true;
    boton.textContent = "Iniciando sesion...";
    mensaje.textContent = "";

    try {

        // enviamos las credenciales a supabase y esperamos su respuesta
        const { data, error } = await clienteSupabase.auth.signInWithPassword({
            email: correo,
            password: contrasena
        });

        // comprobamos si las credenciales son incorrectas
        if (error) {
            mensaje.textContent = "No se ha podido iniciar sesion";
            return;
        }

        // comprobamos que el usuario pertenece a rials g
        const { data: perfil, error: errorPerfil } = await clienteSupabase
            .from("usuarios")
            .select("id")
            .eq("id", data.user.id)
            .maybeSingle();

        // cerramos la sesion si el usuario no tiene un perfil autorizado
        if (errorPerfil || !perfil) {
            await clienteSupabase.auth.signOut();
            mensaje.textContent = "No tienes acceso a Rials 365";
            return;
        }

        // redirigimos al usuario a la pagina principal
        window.location.href = "index.html";

    } catch (error) {

        // mostramos un mensaje si ocurre un error inesperado
        mensaje.textContent = "Error de conexion. Intentalo de nuevo";
        console.error(error);

    } finally {

        // volvemos a habilitar el boton al terminar la operacion
        boton.disabled = false;
        boton.textContent = "Iniciar sesion";

    }

}