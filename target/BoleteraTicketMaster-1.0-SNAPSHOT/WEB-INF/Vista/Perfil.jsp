
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mi perfil | Boletera</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/boletera.css?v=panel-1">

    <style>
        /* Fondo y contenedor */
        body {
            background: var(--page);
            color: var(--text);
        }

        .perfil-container {
            max-width: 750px;
            margin: 40px auto;
            padding: 30px;
            background: var(--surface);
            color: var(--text);
            border-radius: 14px;
            border: 1px solid var(--border); box-shadow: var(--shadow);
        }

        /* Títulos */
        .perfil-container h1 {
            color: var(--text);
            font-size: 38px;
            margin-bottom: 12px;
        }

        .perfil-container h2 {
            color: var(--text);
            font-size: 22px;
            margin-bottom: 12px;
        }

        .perfil-descripcion {
            color: var(--muted);
            margin-bottom: 25px;
            font-size: 16px;
        }

        /* Formulario */
        .perfil-form {
            display: grid;
            gap: 16px;
        }

        .perfil-form label {
            display: block;
            color: var(--text);
            font-weight: 700;
            margin-bottom: 7px;
        }

        .perfil-form input {
            display: block;
            width: 100%;
            min-height: 46px;
            padding: 12px;
            background: var(--page);
            color: var(--text);
            border: 1px solid var(--field-border);
            border-radius: 7px;
            font-size: 15px;
            box-sizing: border-box;
        }

        .perfil-form input:focus {
            outline: 2px solid var(--link);
            border-color: var(--link);
            background: var(--surface);
        }

        .perfil-form input::placeholder {
            color: var(--muted);
        }

        /* Sección de contraseña */
        .perfil-seccion {
            border-top: 1px solid var(--border);
            padding-top: 22px;
            margin-top: 12px;
        }

        .perfil-ayuda {
            color: var(--muted);
            font-size: 14px;
            margin-bottom: 18px;
        }

        /* Botón guardar */
        .perfil-form .button {
            display: inline-block;
            width: 100%;
            padding: 14px;
            background: var(--brand);
            color: #ffffff;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
        }

        .perfil-form .button:hover {
            background: #524eb5;
        }

        /* Mensajes */
        .perfil-mensaje {
            padding: 13px;
            border-radius: 7px;
            margin-bottom: 18px;
            font-weight: 600;
        }

        .perfil-exito {
            background: #1c3a2c;
            color: #b0eac5;
        }

        .perfil-error {
            background: #442830;
            color: #ffc0cd;
        }

        /* Fecha */
        .perfil-fecha {
            color: var(--muted);
            font-size: 14px;
            margin-top: 22px;
        }

        .perfil-fecha strong {
            color: var(--text);
        }

        @media (max-width: 600px) {
            .perfil-container {
                margin: 20px 12px;
                padding: 20px;
            }

            .perfil-container h1 {
                font-size: 30px;
            }
        }
    </style>
</head>

<body>

    <%@ include file="cabecera.jspf" %>
    

    <main class="wrap content">
        <section class="perfil-container">

            <h1>Mi perfil</h1>

            <p class="perfil-descripcion">
                Consulta y actualiza la información de tu cuenta.
            </p>

            <c:if test="${not empty mensaje}">
                <div class="perfil-mensaje perfil-exito" role="status">
                    <c:out value="${mensaje}" />
                </div>
            </c:if>

            <c:if test="${not empty error}">
                <div class="perfil-mensaje perfil-error" role="alert">
                    <c:out value="${error}" />
                </div>
            </c:if>

            <form class="perfil-form"
                  method="post"
                  action="${pageContext.request.contextPath}/perfil">

                <input type="hidden" name="token"
                       value="<c:out value='${sessionScope.tokenSesion}'/>">

                <div>
                    <label for="nombre">Nombre completo</label>
                    <input type="text"
                           id="nombre"
                           name="nombre"
                           maxlength="100"
                           required
                           value="<c:out value='${formularioEnviado ? nombre : perfilNombre}'/>">
                </div>

                <div>
                    <label for="correo">Correo electrónico</label>
                    <input type="email"
                           id="correo"
                           name="correo"
                           maxlength="150"
                           required
                           value="<c:out value='${formularioEnviado ? correo : perfilCorreo}'/>">
                </div>

                <div>
                    <label for="telefono">Teléfono</label>
                    <input type="tel"
                           id="telefono"
                           name="telefono"
                           maxlength="15"
                           value="<c:out value='${formularioEnviado ? telefono : perfilTelefono}'/>">
                </div>

                <div class="perfil-seccion">
                

<div class="perfil-seccion">

    <h2>Cambiar contraseña</h2>

    <p class="perfil-ayuda">
        Si no deseas cambiar tu contraseña, deja estos campos vacíos.
        La nueva contraseña debe tener entre 15 y 256 caracteres.
    </p>

    <label for="contrasenaActual">Contraseña actual</label>

    <div class="password-wrapper">
        <input type="password"
               id="contrasenaActual"
               name="contrasenaActual"
               autocomplete="current-password">

        <button type="button"
                class="btn-ver-password"
                onclick="alternarPassword('contrasenaActual', this)"
                aria-label="Mostrar contraseña actual">
            👁
        </button>
    </div>

    <label for="contrasenaNueva">Nueva contraseña</label>

    <div class="password-wrapper">
        <input type="password"
               id="contrasenaNueva"
               name="contrasenaNueva"
               minlength="15"
               maxlength="256"
               autocomplete="new-password">

        <button type="button"
                class="btn-ver-password"
                onclick="alternarPassword('contrasenaNueva', this)"
                aria-label="Mostrar nueva contraseña">
            👁
        </button>
    </div>


        <script>
    function alternarPassword(id, boton) {
        const campo = document.getElementById(id);

        if (campo.type === "password") {
            campo.type = "text";
            boton.textContent = "🙈";
            boton.setAttribute("aria-label", "Ocultar contraseña");
        } else {
            campo.type = "password";
            boton.textContent = "👁";
            boton.setAttribute("aria-label", "Mostrar contraseña");
        }
    }
</script>
    </div>
</div>


                <button class="button" type="submit">
                    Guardar cambios
                </button>

            </form>

            <p class="perfil-fecha">
                Fecha de registro:
                <strong><c:out value="${perfilFechaRegistro}"/></strong>
            </p>

        </section>
    </main>

</body>
</html>
