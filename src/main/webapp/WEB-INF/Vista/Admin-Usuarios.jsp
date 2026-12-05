
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Administrar usuarios | Boletera</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/boletera.css?v=panel-1">

    <script src="<c:url value='/assets/busqueda.js'/>" defer></script>
    <script src="<c:url value='/assets/admin-usuarios.js'/>" defer></script>
   <style>
    .admin-usuarios {
        width: min(100% - 2rem, 70rem);
        margin: 35px auto;
        padding: 20px;
        color: var(--text);
    }

    /* TITULOS Y TEXTO EN BLANCO */
    .admin-usuarios h1,
    .admin-usuarios > p {
        color: #ffffff;
    }

    .admin-usuarios h2 {
        color: var(--text);
    }

    .tabla-contenedor {
        overflow-x: auto;
        margin-top: 20px;
    }

    .tabla-admin {
        width: 100%;
        border-collapse: collapse;
        background: var(--surface);
    }

    .tabla-admin th,
    .tabla-admin td {
        padding: 12px;
        border: 1px solid var(--border);
        text-align: left;
        color: var(--text);
    }

    .tabla-admin th {
        background: var(--surface-raised);
        color: var(--text);
        font-weight: bold;
        border-bottom: 2px solid var(--brand);
    }

    .tabla-admin tbody tr:nth-child(even) {
        background: var(--page);
    }

    .tabla-admin tbody tr:hover {
        background: var(--surface-raised);
    }

    .estado-activo {
        color: #a5e3bd;
        font-weight: bold;
    }

    .estado-inactivo {
        color: #ffb2bf;
        font-weight: bold;
    }

    .acciones {
        display: flex;
        gap: 8px;
        flex-wrap: wrap;
    }

    .btn-admin {
        display: inline-block;
        padding: 8px 12px;
        background: var(--brand);
        color: white;
        border: none;
        border-radius: 5px;
        text-decoration: none;
        cursor: pointer;
    }

    .btn-admin:hover {
        background: #524eb5;
        color: white;
    }

    .btn-desactivar {
        background: #b52d35;
    }

    .btn-desactivar:hover {
        background: #8f2028;
    }

    .panel-admin {
        background: var(--surface);
        padding: 20px;
        border-radius: 8px;
        margin: 25px 0;
        border: 1px solid var(--border);
    }

    .mensaje-admin {
        padding: 12px;
        margin: 15px 0;
        background: var(--surface-raised);
        color: var(--text);
        border-left: 4px solid var(--brand);
        border-radius: 5px;
    }

    .form-desactivar {
        margin: 0;
    }

    @media (max-width: 600px) {
        .admin-usuarios {
            padding: 12px;
        }

        .tabla-admin th,
        .tabla-admin td {
            padding: 9px;
            font-size: 13px;
        }
    }
</style>
</head>

<body>

<%@ include file="cabecera.jspf" %>

<main class="admin-usuarios">

    <h1>Administrar usuarios</h1>

    <p>Consulta las cuentas registradas y sus compras.</p>

    <c:if test="${param.resultado eq 'desactivado'}">
        <p class="mensaje-admin">
            La cuenta se desactivó correctamente.
        </p>
    </c:if>

    <c:if test="${param.resultado eq 'no-desactivado'}">
        <p class="mensaje-admin">
            No fue posible desactivar la cuenta. Puede estar inactiva
            o tener permisos de administrador.
        </p>
    </c:if>

    <label data-filtro-usuarios hidden>Buscar usuarios
        <input type="search" placeholder="Nombre, correo o teléfono"
               aria-controls="tabla-usuarios" autocomplete="off">
    </label>
    <p class="notice" data-sin-usuarios role="status" hidden>No se encontraron usuarios que coincidan con la búsqueda.</p>

    <!-- TABLA DE USUARIOS -->

    <div class="tabla-contenedor">

        <table class="tabla-admin" id="tabla-usuarios">

            <thead>
                <tr>
                    <th>ID</th>
                    <th>Nombre</th>
                    <th>Correo</th>
                    <th>Teléfono</th>
                    <th>Rol</th>
                    <th>Compras</th>
                    <th>Estado</th>
                    <th>Acciones</th>
                </tr>
            </thead>

            <tbody>

                <c:forEach var="u" items="${usuarios}">

                    <tr>
                        <td><c:out value="${u.id}"/></td>
                        <td data-usuario-nombre><c:out value="${u.nombre}"/></td>
                        <td data-usuario-correo><c:out value="${u.correo}"/></td>
                        <td data-usuario-telefono><c:out value="${u.telefono}"/></td>
                        <td><c:out value="${u.roles}"/></td>
                        <td><c:out value="${u.totalCompras}"/></td>

                        <td>
                            <c:choose>
                                <c:when test="${u.estado eq 'activo'}">
                                    <span class="estado-activo">Activo</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="estado-inactivo">Inactivo</span>
                                </c:otherwise>
                            </c:choose>
                        </td>

                        <td>
                            <div class="acciones">

                                <a class="btn-admin"
                                   href="${pageContext.request.contextPath}/admin/usuarios?usuario=${u.id}">
                                    Ver compras
                                </a>

                                <c:if test="${u.estado eq 'activo'
                                    and u.id ne sessionScope.usuarioId
                                    and not (u.roles ne null and u.roles.contains('Administrador'))}">

                                    <form method="post"
                                          class="form-desactivar"
                                          action="${pageContext.request.contextPath}/admin/usuarios"
                                          onsubmit="return confirm('¿Deseas desactivar esta cuenta?');">

                                        <input type="hidden"
                                               name="token"
                                               value="<c:out value='${sessionScope.tokenSesion}'/>">

                                        <input type="hidden"
                                               name="idUsuario"
                                               value="${u.id}">

                                        <button type="submit"
                                                class="btn-admin btn-desactivar">
                                            Desactivar
                                        </button>

                                    </form>

                                </c:if>

                            </div>
                        </td>
                    </tr>

                </c:forEach>

                <c:if test="${empty usuarios}">
                    <tr>
                        <td colspan="8">
                            No hay usuarios registrados.
                        </td>
                    </tr>
                </c:if>

            </tbody>
        </table>

    </div>

    <!-- INFORMACIÓN DEL USUARIO -->

    <c:if test="${not empty usuarioSeleccionado}">

        <section class="panel-admin">

            <h2>Información del usuario</h2>

            <p>
                <strong>Nombre:</strong>
                <c:out value="${usuarioSeleccionado.nombre}"/>
            </p>

            <p>
                <strong>Correo:</strong>
                <c:out value="${usuarioSeleccionado.correo}"/>
            </p>

            <p>
                <strong>Teléfono:</strong>
                <c:out value="${usuarioSeleccionado.telefono}"/>
            </p>

            <p>
                <strong>Estado:</strong>
                <c:out value="${usuarioSeleccionado.estado}"/>
            </p>

            <h2>Historial de compras</h2>

            <c:choose>

                <c:when test="${empty compras}">
                    <p>Este usuario todavía no tiene compras.</p>
                </c:when>

                <c:otherwise>

                    <div class="tabla-contenedor">

                        <table class="tabla-admin">

                            <thead>
                                <tr>
                                    <th>Compra</th>
                                    <th>Fecha</th>
                                    <th>Boletos</th>
                                    <th>Total</th>
                                    <th>Estado</th>
                                    <th>Detalles</th>
                                </tr>
                            </thead>

                            <tbody>

                                <c:forEach var="compra" items="${compras}">

                                    <tr>
                                        <td>#<c:out value="${compra.id}"/></td>

                                        <td>
                                            <fmt:formatDate value="${compra.fecha}"
                                                            pattern="dd/MM/yyyy HH:mm"/>
                                        </td>

                                        <td>
                                            <c:out value="${compra.cantidadBoletos}"/>
                                        </td>

                                        <td>
                                            <c:out value="${compra.moneda}"/>
                                            <fmt:formatNumber value="${compra.total}"
                                                              minFractionDigits="2"/>
                                        </td>

                                        <td>
                                            <c:out value="${compra.estado}"/>
                                        </td>

                                        <td>
                                            <a class="btn-admin"
                                               href="${pageContext.request.contextPath}/admin/usuarios?usuario=${usuarioSeleccionado.id}&compra=${compra.id}">
                                                Ver boletos
                                            </a>
                                        </td>
                                    </tr>

                                </c:forEach>

                            </tbody>
                        </table>

                    </div>

                </c:otherwise>

            </c:choose>

        </section>

    </c:if>

    <!-- DETALLES DE LA COMPRA -->

    <c:if test="${not empty compraSeleccionada}">

        <section class="panel-admin">

            <h2>
                Detalles de la compra #<c:out value="${compraSeleccionada}"/>
            </h2>

            <c:choose>

                <c:when test="${empty detalles}">
                    <p>No se encontraron boletos para esta compra.</p>
                </c:when>

                <c:otherwise>

                    <div class="tabla-contenedor">

                        <table class="tabla-admin">

                            <thead>
                                <tr>
                                    <th>Boleto</th>
                                    <th>Código</th>
                                    <th>Evento</th>
                                    <th>Fecha</th>
                                    <th>Hora</th>
                                    <th>Sede</th>
                                    <th>Zona</th>
                                    <th>Tipo</th>
                                    <th>Asiento</th>
                                    <th>Precio</th>
                                    <th>Estado</th>
                                </tr>
                            </thead>

                            <tbody>

                                <c:forEach var="b" items="${detalles}">

                                    <tr>
                                        <td><c:out value="${b.id}"/></td>
                                        <td><c:out value="${b.codigo}"/></td>
                                        <td><c:out value="${b.evento}"/></td>

                                        <td>
                                            <fmt:formatDate value="${b.fecha}"
                                                            pattern="dd/MM/yyyy"/>
                                        </td>

                                        <td><c:out value="${b.hora}"/></td>
                                        <td><c:out value="${b.sede}"/></td>
                                        <td><c:out value="${b.zona}"/></td>
                                        <td><c:out value="${b.tipo}"/></td>

                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty b.fila}">
                                                    <c:out value="${b.fila}"/>
                                                    <c:out value="${b.numero}"/>
                                                </c:when>
                                                <c:otherwise>
                                                    General
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <td>
                                            $<fmt:formatNumber value="${b.precio}"
                                                              minFractionDigits="2"/>
                                        </td>

                                        <td><c:out value="${b.estado}"/></td>
                                    </tr>

                                </c:forEach>

                            </tbody>
                        </table>

                    </div>

                </c:otherwise>

            </c:choose>

            <p>
                <a class="btn-admin"
                   href="${pageContext.request.contextPath}/admin/usuarios?usuario=${usuarioSeleccionado.id}">
                    Regresar a las compras
                </a>
            </p>

        </section>

    </c:if>

</main>

</body>
</html>
