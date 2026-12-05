<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<fmt:setLocale value="es_MX" />
<!doctype html>
<html lang="es-MX">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Administración | Boletera</title>
  <link rel="stylesheet" href="<c:url value='/assets/boletera.css'><c:param name='v' value='funciones-prefijos'/></c:url>">
  <script src="<c:url value='/assets/busqueda.js'/>" defer></script>
  <script src="<c:url value='/assets/sugerencias.js'><c:param name='v' value='prefijos'/></c:url>" defer></script>
  <script src="<c:url value='/assets/admin-funciones.js'><c:param name='v' value='abrir-edicion-sede' /></c:url>" defer></script>
</head>
<body>
  <%@ include file="cabecera.jspf" %>
  <main class="wrap content detail">
    <h1>Administración</h1>
    <c:url value="/admin/eventos" var="panel" />
    <c:url value="/admin/eventos" var="panelFunciones"><c:param name="seccion" value="funciones" /></c:url>
    <c:if test="${not empty error}"><p class="notice" role="alert"><c:out value="${error}" /></p></c:if>
    <c:if test="${param.guardado eq '1' and empty error}"><p class="notice" role="status">Cambios guardados.</p></c:if>
    <c:choose>
      <c:when test="${not empty funcion}">
        <a class="back" href="${panelFunciones}">← Volver a funciones</a>
        <h2><c:out value="${funcion.titulo}" /></h2>
        <p><c:out value="${funcion.sede}" /> · <c:out value="${funcion.ciudad}" /></p>
        <c:choose>
        <c:when test="${funcion.estado eq 'cancelado'}">
          <p class="notice">Evento cancelado. Sus funciones ya no aparecen en la cartelera.</p>
        </c:when>
        <c:otherwise>
        <c:if test="${funcion.estado eq 'inactivo'}">
          <p class="notice">Evento oculto de la cartelera. Usa el icono de visibilidad en «Funciones registradas» para volver a mostrarlo.</p>
        </c:if>
        <c:if test="${funcion.finalizada}">
          <p class="notice">La función ya terminó según su fecha y hora guardadas. Si la fecha es incorrecta, corrígela en «Modificar horario» para que vuelva a aparecer en la cartelera.</p>
        </c:if>
        <section class="summary admin-seccion">
          <h3>Editar evento</h3>
          <form class="admin-form" method="post" action="${panel}">
            <input type="hidden" name="accion" value="nombre">
            <input type="hidden" name="funcion" value="${funcion.idFecha}">
            <input type="hidden" name="token" value="<c:out value='${sessionScope.tokenSesion}' />">
            <label>Nombre del evento
              <input type="text" name="nombre" maxlength="150" value="<c:out value="${param.accion eq 'nombre' ? param.nombre : funcion.titulo}" />" required>
            </label>
            <label>Categoría
              <select name="categoria" required>
                <option value="">Elige una categoría</option>
                <c:forEach var="categoria" items="${categorias}">
                  <option value="${categoria.id}" ${categoria.id eq (param.accion eq 'nombre' ? param.categoria : funcion.idCategoria) ? 'selected' : ''}><c:out value="${categoria.nombre}" /></option>
                </c:forEach>
              </select>
            </label>
            <button class="button" type="submit">Guardar evento</button>
          </form>
        </section>
        <section class="summary admin-seccion">
          <h3>Modificar horario</h3>
          <form class="admin-form" method="post" action="${panel}">
            <input type="hidden" name="accion" value="horario">
            <input type="hidden" name="funcion" value="${funcion.idFecha}">
            <%@ include file="admin-horario.jspf" %>
            <button class="button" type="submit">Guardar horario</button>
          </form>
        </section>
        <section class="admin-seccion">
          <h3>Precio y cupo de boletos por zona</h3>
          <c:if test="${empty zonas}"><p class="notice">Agrega una zona para configurar el cupo y el precio de esta función.</p></c:if>
          <details class="summary admin-seccion admin-sede" ${empty zonas or param.accion eq 'zona' ? 'open' : ''}>
            <summary>Agregar zona</summary>
            <form class="admin-form" method="post" action="${panel}">
              <input type="hidden" name="accion" value="zona">
              <input type="hidden" name="funcion" value="${funcion.idFecha}">
              <input type="hidden" name="token" value="<c:out value='${sessionScope.tokenSesion}' />">
              <label>Nombre de la zona
                <input name="nombreZona" maxlength="100" placeholder="General" value="<c:out value='${param.nombreZona}' />" required>
              </label>
              <label>Capacidad de la zona
                <input type="number" name="capacidadZona" min="1" max="2147483647" value="<c:out value='${param.capacidadZona}' />" required>
              </label>
              <label>Cupo de boletos para esta función
                <input type="number" name="cupo" min="0" max="2147483647" value="<c:out value="${param.accion eq 'zona' ? param.cupo : ''}" />" required>
              </label>
              <label>Precio por boleto (MXN)
                <input type="number" name="precio" min="0" max="9999999999.99" step="0.01" value="<c:out value="${param.accion eq 'zona' ? param.precio : ''}" />" required>
              </label>
              <button class="button" type="submit">Guardar zona y boletos</button>
            </form>
          </details>
          <div class="zones">
            <c:forEach var="zona" items="${zonas}">
              <article class="summary">
                <h4><c:out value="${zona.nombre}" /></h4>
                <p>Capacidad de la zona: ${zona.capacidad} · Vendidos o reservados: ${zona.ocupados}</p>
                <form class="admin-form" method="post" action="${panel}">
                  <input type="hidden" name="accion" value="boletos">
                  <input type="hidden" name="token" value="<c:out value='${sessionScope.tokenSesion}' />">
                  <input type="hidden" name="funcion" value="${funcion.idFecha}">
                  <input type="hidden" name="zona" value="${zona.id}">
                  <label>Precio por boleto (MXN)
                    <input type="number" name="precio" min="0" max="9999999999.99" step="0.01" value="${zona.precio}" required>
                  </label>
                  <label>Cupo total
                    <input type="number" name="cupo" min="${zona.ocupados}" max="${zona.capacidad}" step="1" value="${zona.cupo}" readonly required>
                  </label>
                  <label class="admin-casilla">
                    <input type="checkbox" name="editarCupo" value="si" data-editar-cupo>
                    Editar cupo de esta función
                  </label>
                  <button class="button" type="submit">Guardar boletos</button>
                </form>
                <c:if test="${funcion.categoria eq 'Cine'}">
                  <form class="admin-form admin-seccion" method="post" action="${panel}">
                    <input type="hidden" name="accion" value="numeroSala">
                    <input type="hidden" name="token" value="<c:out value='${sessionScope.tokenSesion}' />">
                    <input type="hidden" name="funcion" value="${funcion.idFecha}">
                    <input type="hidden" name="zona" value="${zona.id}">
                    <label>Número de sala
                      <input type="number" name="numeroSala" min="1" max="2147483647" step="1" value="${zona.numeroSala}">
                    </label>
                    <button class="button" type="submit">Guardar número de sala</button>
                  </form>
                </c:if>
              </article>
            </c:forEach>
          </div>
        </section>
        <section class="summary admin-seccion">
          <h3>Cancelar evento</h3>
          <p>Al cancelar el evento, todas sus funciones se retiran de la cartelera.</p>
          <form class="admin-form" method="post" action="${panel}">
            <input type="hidden" name="accion" value="cancelar">
            <input type="hidden" name="funcion" value="${funcion.idFecha}">
            <input type="hidden" name="token" value="<c:out value='${sessionScope.tokenSesion}' />">
            <label class="asiento-opcion">
              <input type="checkbox" name="confirmar" value="si" required>
              Confirmo que quiero cancelar todas las funciones de este evento.
            </label>
            <button class="button" type="submit">Cancelar evento</button>
          </form>
        </section>
        </c:otherwise>
        </c:choose>
      </c:when>
      <c:otherwise>
        <div class="admin-panel">
          <details class="summary admin-sede" ${param.accion eq 'crear' ? 'open' : ''}>
            <summary>Crear evento nuevo</summary>
            <div class="admin-panel-contenido">
              <c:set var="recuperarProgramacion" value="${param.accion eq 'crear'}" />
              <form class="admin-form" method="post" action="${panel}" data-programacion>
                <input type="hidden" name="accion" value="crear">
                <label>Nombre <input type="text" name="nombre" maxlength="150" value="<c:out value="${recuperarProgramacion ? param.nombre : ''}" />" required></label>
                <label>Descripción <textarea name="descripcion" maxlength="4000" rows="3"><c:out value="${recuperarProgramacion ? param.descripcion : ''}" /></textarea></label>
                <label>Categoría
                  <select name="categoria" data-categoria-programacion required>
                    <option value="">Elige una categoría</option>
                    <c:forEach var="categoria" items="${categorias}">
                      <option value="${categoria.id}" data-requiere-fin="${categoria.requiereFin}" data-categoria="<c:out value='${categoria.nombre}' />" ${recuperarProgramacion and categoria.id eq param.categoria ? 'selected' : ''}><c:out value="${categoria.nombre}" /></option>
                    </c:forEach>
                  </select>
                </label>
                <div class="admin-fila-sede">
                  <label data-filtro-sede hidden>Buscar sede
                    <input type="search" placeholder="Nombre del lugar" autocomplete="off">
                  </label>
                  <%@ include file="admin-sede.jspf" %>
                  <span data-estado-sede role="status" hidden>Sin sedes que coincidan con la búsqueda.</span>
                </div>
                <%@ include file="admin-programacion.jspf" %>
                <section class="summary admin-form" aria-labelledby="boletos-evento-nuevo">
                  <h3 id="boletos-evento-nuevo">Precio y cupo de boletos</h3>
                  <p data-elegir-sede ${recuperarProgramacion and not empty param.sede ? 'hidden' : ''}>Elige una sede para configurar sus zonas.</p>
                  <c:forEach var="sede" items="${sedes}">
                    <c:set var="sedeElegida" value="${recuperarProgramacion and sede.id eq param.sede}" />
                    <fieldset class="programacion-funcion admin-zonas-iniciales" data-sede-boletos="${sede.id}" ${sedeElegida ? '' : 'hidden disabled'}>
                      <legend>Zonas de la sede</legend>
                      <c:if test="${sede.zonas[0].id eq 0}"><p>Esta sede no tiene zonas. Se creará una zona General al guardar.</p></c:if>
                      <c:forEach var="zona" items="${sede.zonas}">
                        <c:set var="campoPrecio" value="precioZona_${zona.id}" />
                        <c:set var="campoCupo" value="cupoZona_${zona.id}" />
                        <fieldset class="programacion-funcion">
                          <legend><c:out value="${zona.nombre}" /> · Capacidad: ${zona.capacidad}</legend>
                          <input type="hidden" name="zonaBoleto" value="${zona.id}">
                          <label>Precio por boleto (MXN)
                            <input type="number" name="${campoPrecio}" min="0" max="9999999999.99" step="0.01" required
                                   value="<c:out value="${sedeElegida ? param[campoPrecio] : ''}" />">
                          </label>
                          <label>Cupo
                            <input type="number" name="${campoCupo}" min="0" max="${zona.capacidad}" step="1" required
                                   value="<c:out value="${sedeElegida and param[campoCupo] ne null ? param[campoCupo] : zona.capacidad}" />">
                          </label>
                        </fieldset>
                      </c:forEach>
                    </fieldset>
                  </c:forEach>
                </section>
                <button class="button" type="submit">Crear evento y función</button>
              </form>
            </div>
          </details>
          <details class="summary admin-sede" ${param.accion eq 'sede' ? 'open' : ''}>
            <summary>Crear sede nueva</summary>
            <div class="admin-panel-contenido">
              <c:set var="recuperarSede" value="${param.accion eq 'sede'}" />
              <form class="admin-form" method="post" action="${panel}">
                <input type="hidden" name="accion" value="sede">
                <input type="hidden" name="token" value="<c:out value='${sessionScope.tokenSesion}' />">
                <label>Nombre de la sede <input name="nombre" maxlength="150" value="<c:out value="${recuperarSede ? param.nombre : ''}" />" required></label>
                <label>Dirección <input name="direccion" maxlength="255" value="<c:out value="${recuperarSede ? param.direccion : ''}" />" required></label>
                <label>Ciudad <input name="ciudad" maxlength="100" value="<c:out value="${recuperarSede ? param.ciudad : ''}" />" required></label>
                <label>Capacidad total <input type="number" name="capacidad" min="1" max="2147483647" value="<c:out value="${recuperarSede ? param.capacidad : ''}" />" required></label>
                <button class="button" type="submit">Guardar sede</button>
              </form>
            </div>
          </details>
          <details id="editar-sedes" class="summary admin-sede" ${not empty param.sedeEditar or param.sedeEliminada eq '1' ? 'open' : ''}>
            <summary>Editar sedes</summary>
            <div class="admin-panel-contenido">
              <c:if test="${param.sedeEliminada eq '1'}">
                <p class="notice" role="status">La sede se eliminó de la lista de sedes activas.</p>
              </c:if>
              <c:choose>
                <c:when test="${empty sedes}">
                  <p class="notice">Todavía no hay sedes registradas.</p>
                </c:when>
                <c:otherwise>
                  <form class="admin-form" method="get" action="${panel}#editar-sedes" data-editar-sede>
                    <div class="admin-fila-sede">
                      <div class="sugeridor-sedes" hidden>
                        <label>Buscar sede
                          <input type="search" placeholder="Nombre, ciudad o dirección"
                                 role="combobox" aria-autocomplete="list" aria-expanded="false"
                                 aria-controls="sugerencias-sedes" autocomplete="off">
                        </label>
                        <ul class="sugerencias-sedes" id="sugerencias-sedes" role="listbox" aria-label="Sedes encontradas" hidden></ul>
                        <span class="sr-only" role="status" data-sugerencias-estado></span>
                      </div>
                      <label>Sede
                        <select name="sedeEditar" required>
                          <option value="" disabled ${empty sedeEditada ? 'selected' : ''}>Elige una sede</option>
                          <c:forEach var="sede" items="${sedes}">
                            <option value="${sede.id}" data-direccion="<c:out value='${sede.direccion}'/>" ${sede.id eq sedeEditada.id ? 'selected' : ''}><c:out value="${sede.nombre}" /></option>
                          </c:forEach>
                        </select>
                      </label>
                    </div>
                    <button class="button" type="submit">Cargar sede</button>
                  </form>
                  <c:if test="${not empty sedeEditada}">
                    <c:set var="recuperarEdicion" value="${param.accion eq 'editarSede'}" />
                    <form class="admin-form admin-seccion" method="post" action="${panel}">
                      <input type="hidden" name="accion" value="editarSede">
                      <input type="hidden" name="token" value="<c:out value='${sessionScope.tokenSesion}' />">
                      <input type="hidden" name="sedeEditar" value="${sedeEditada.id}">
                      <label>Nombre de la sede
                        <input name="nombre" maxlength="150" value="<c:out value="${recuperarEdicion ? param.nombre : sedeEditada.nombreSede}" />" required>
                      </label>
                      <label>Dirección
                        <input name="direccion" maxlength="255" value="<c:out value="${recuperarEdicion ? param.direccion : sedeEditada.direccion}" />" required>
                      </label>
                      <label>Ciudad
                        <input name="ciudad" maxlength="100" value="<c:out value="${recuperarEdicion ? param.ciudad : sedeEditada.ciudad}" />" required>
                      </label>
                      <label>Capacidad total
                        <input type="number" name="capacidad" min="1" max="2147483647" value="<c:out value="${recuperarEdicion ? param.capacidad : sedeEditada.capacidadTotal}" />" required>
                      </label>
                      <button class="button" type="submit">Guardar cambios de la sede</button>
                    </form>
                    <details class="summary admin-seccion">
                      <summary>Eliminar sede</summary>
                      <form class="admin-form" method="post" action="${panel}">
                        <input type="hidden" name="accion" value="eliminarSede">
                        <input type="hidden" name="token" value="<c:out value='${sessionScope.tokenSesion}' />">
                        <input type="hidden" name="sedeEditar" value="${sedeEditada.id}">
                        <p>Eliminar <strong><c:out value="${sedeEditada.nombreSede}"/></strong> impedirá programar nuevas funciones en esta sede. Las funciones ya programadas y sus boletos se conservan.</p>
                        <button class="button" type="submit">Confirmar eliminación</button>
                      </form>
                    </details>
                  </c:if>
                </c:otherwise>
              </c:choose>
            </div>
          </details>
          <details class="summary admin-sede" ${param.seccion eq 'funciones' or param.buscar ne null or param.fechaFiltro ne null or param.estadoFiltro ne null or param.accion eq 'agregar' ? 'open' : ''}>
            <summary>Funciones</summary>
            <div class="admin-panel-contenido">
              <c:if test="${not empty eventosActivos}">
                <details class="summary admin-seccion" ${param.accion eq 'agregar' ? 'open' : ''}>
                  <summary>Agregar función a un evento</summary>
                  <c:set var="recuperarProgramacion" value="${param.accion eq 'agregar'}" />
                  <form class="admin-form" method="post" action="${panel}" data-programacion>
                    <input type="hidden" name="accion" value="agregar">
                    <label>Evento
                      <select name="evento" data-categoria-programacion required>
                        <option value="">Elige un evento</option>
                        <c:forEach var="evento" items="${eventosActivos}">
                          <option value="${evento.id}" data-requiere-fin="${evento.requiereFin}" data-categoria="<c:out value='${evento.categoria}' />" ${recuperarProgramacion and evento.id eq param.evento ? 'selected' : ''}><c:out value="${evento.nombre}" /></option>
                        </c:forEach>
                      </select>
                    </label>
                    <%@ include file="admin-sede.jspf" %>
                    <%@ include file="admin-programacion.jspf" %>
                    <button class="button" type="submit">Agregar función</button>
                  </form>
                </details>
              </c:if>
              <h2>Funciones registradas</h2>
              <c:if test="${hayFunciones}">
                <form class="filters" method="get" action="${panel}">
                  <div class="sugeridor-sedes" data-busqueda-prefijos>
                    <label>Nombre del evento
                      <input type="search" name="buscar" autocomplete="off" value="<c:out value='${param.buscar}' />">
                    </label>
                    <ul class="sugerencias-sedes" id="sugerencias-funciones" role="listbox" aria-label="Eventos encontrados" hidden></ul>
                    <span class="sr-only" role="status"></span>
                    <template><c:forEach var="titulo" items="${nombresFunciones}"><span><c:out value="${titulo}"/></span></c:forEach></template>
                  </div>
                  <label>Fecha de la función
                    <input type="date" name="fechaFiltro" value="<c:out value='${param.fechaFiltro}' />">
                  </label>
                  <label>Estado
                    <select name="estadoFiltro">
                      <option value="">Todas las funciones</option>
                      <option value="pasadas" ${param.estadoFiltro eq 'pasadas' ? 'selected' : ''}>Pasadas</option>
                      <option value="visibles" ${param.estadoFiltro eq 'visibles' ? 'selected' : ''}>Visibles en cartelera</option>
                      <option value="ocultas" ${param.estadoFiltro eq 'ocultas' ? 'selected' : ''}>Ocultas</option>
                      <option value="canceladas" ${param.estadoFiltro eq 'canceladas' ? 'selected' : ''}>Canceladas</option>
                    </select>
                  </label>
                  <button class="button" type="submit">Filtrar</button>
                  <a href="${panelFunciones}">Limpiar filtros</a>
                </form>
              </c:if>
              <c:if test="${empty funciones}">
                <p class="notice">${hayFunciones ? 'No hay funciones que coincidan con los filtros.' : 'Aún no hay funciones para administrar.'}</p>
              </c:if>
              <div class="zones">
                <c:forEach var="funcion" items="${funciones}">
                  <c:url value="/admin/eventos" var="editar"><c:param name="funcion" value="${funcion.idFecha}" /></c:url>
                  <article class="zone">
                    <div>
                      <strong><c:out value="${funcion.titulo}" /></strong>
                      <p><c:out value="${funcion.sede}" /> · <fmt:formatDate value="${funcion.fecha}" pattern="dd/MM/yyyy" /> · <fmt:formatDate value="${funcion.hora}" pattern="HH:mm" /> h</p>
                      <c:choose>
                        <c:when test="${funcion.estado eq 'cancelado'}"><p>Cancelado · Fuera de cartelera</p></c:when>
                        <c:when test="${funcion.estado eq 'inactivo'}"><p>Evento oculto · Fuera de cartelera</p></c:when>
                        <c:when test="${funcion.finalizada}"><p>Función finalizada · Fuera de cartelera</p></c:when>
                        <c:otherwise><p>Visible en cartelera</p></c:otherwise>
                      </c:choose>
                    </div>
                    <div class="acciones-funcion">
                      <c:choose>
                        <c:when test="${funcion.estado eq 'cancelado'}"><a class="button" href="${editar}">Ver evento cancelado</a></c:when>
                        <c:otherwise>
                          <a class="button" href="${editar}">Administrar evento y función</a>
                          <c:set var="oculto" value="${funcion.estado eq 'inactivo'}" />
                          <c:set var="etiquetaVisibilidad" value="${oculto ? 'Mostrar evento en cartelera' : 'Ocultar evento de la cartelera'}" />
                          <form method="post" action="${panel}">
                            <input type="hidden" name="accion" value="${oculto ? 'mostrar' : 'ocultar'}">
                            <input type="hidden" name="evento" value="${funcion.idEvento}">
                            <input type="hidden" name="token" value="<c:out value='${sessionScope.tokenSesion}' />">
                            <input type="hidden" name="buscar" value="<c:out value='${param.buscar}' />">
                            <input type="hidden" name="fechaFiltro" value="<c:out value='${param.fechaFiltro}' />">
                            <input type="hidden" name="estadoFiltro" value="<c:out value='${param.estadoFiltro}' />">
                            <button class="button boton-visibilidad" type="submit" title="${etiquetaVisibilidad}" aria-label="${etiquetaVisibilidad}">
                              <span class="icono-ojo ${oculto ? 'icono-ojo-oculto' : ''}" aria-hidden="true"></span>
                            </button>
                          </form>
                        </c:otherwise>
                      </c:choose>
                    </div>
                  </article>
                </c:forEach>
              </div>
            </div>
          </details>
        </div>
      </c:otherwise>
    </c:choose>
  </main>
</body>
</html>
