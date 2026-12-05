<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setLocale value="es_MX"/>
<c:url value="/admin/estadisticas" var="panelVentas"/>
<!doctype html>
<html lang="es-MX">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Estadísticas de ventas | Boletera</title>
  <link rel="stylesheet" href="<c:url value='/assets/boletera.css'><c:param name='v' value='sugerir-sedes'/></c:url>">
  <script src="<c:url value='/assets/busqueda.js'/>" defer></script>
  <script src="<c:url value='/assets/sugerencias.js'><c:param name='v' value='prefijos'/></c:url>" defer></script>
  <style>
    .ventas-filtros, .ventas-indicadores {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(min(100%, 11rem), 1fr));
      gap: 1rem;
    }
    .ventas-filtros > label { min-width: 0; }
    .ventas-acciones {
      grid-column: 1 / -1;
      display: flex;
      align-items: center;
      flex-wrap: wrap;
      gap: .75rem;
    }
    .ventas-seccion { margin-block: 1.75rem; }
    .ventas-indicadores article { padding: 1rem; }
    .ventas-indicadores h3 { color: var(--muted); font-size: .95rem; }
    .ventas-indicadores strong { font-size: 1.4rem; overflow-wrap: anywhere; }
    .ventas-tabla { overflow-x: auto; border: 1px solid var(--border); border-radius: .75rem; }
    .ventas-tabla table { width: 100%; border-collapse: collapse; background: var(--surface); }
    .ventas-tabla th, .ventas-tabla td { padding: .75rem; text-align: left; }
    .ventas-tabla th { background: var(--surface-raised); }
    .ventas-tabla tbody tr + tr { border-top: 1px solid var(--border); }
    .ventas-tabla [aria-current] { font-weight: 700; }
    .ventas-progreso { max-width: 30rem; margin-top: 1rem; }
    .ventas-progreso meter { width: 100%; height: 1rem; }
  </style>
</head>
<body>
<%@ include file="cabecera.jspf" %>
<main class="wrap content">
  <h1>Estadísticas de ventas</h1>

  <form class="summary ventas-filtros" method="get" action="${panelVentas}" aria-label="Filtros de ventas">
    <div class="sugeridor-sedes" data-busqueda-prefijos>
      <label>Ciudad
        <input type="search" name="ciudad" maxlength="100" value="<c:out value='${param.ciudad}'/>" autocomplete="off">
      </label>
      <ul class="sugerencias-sedes" id="sugerencias-ventas-ciudad" role="listbox" aria-label="Coincidencias de Ciudad" hidden></ul>
      <span class="sr-only" role="status"></span>
      <template><c:forEach var="opcion" items="${sugerencias['ciudad']}"><span><c:out value="${opcion}"/></span></c:forEach></template>
    </div>
    <div class="sugeridor-sedes" data-busqueda-prefijos>
      <label>Sede o lugar
        <input type="search" name="sede" maxlength="150" value="<c:out value='${param.sede}'/>" autocomplete="off">
      </label>
      <ul class="sugerencias-sedes" id="sugerencias-ventas-sede" role="listbox" aria-label="Coincidencias de Sede o lugar" hidden></ul>
      <span class="sr-only" role="status"></span>
      <template><c:forEach var="opcion" items="${sugerencias['sede']}"><span><c:out value="${opcion}"/></span></c:forEach></template>
    </div>
    <div class="sugeridor-sedes" data-busqueda-prefijos>
      <label>Evento
        <input type="search" name="evento" maxlength="150" value="<c:out value='${param.evento}'/>" autocomplete="off">
      </label>
      <ul class="sugerencias-sedes" id="sugerencias-ventas-evento" role="listbox" aria-label="Coincidencias de Evento" hidden></ul>
      <span class="sr-only" role="status"></span>
      <template><c:forEach var="opcion" items="${sugerencias['evento']}"><span><c:out value="${opcion}"/></span></c:forEach></template>
    </div>
    <label>Fecha de la función
      <input type="date" name="fecha" value="<c:out value='${param.fecha}'/>">
    </label>
    <label>Hora de inicio
      <input type="time" name="hora" value="<c:out value='${param.hora}'/>">
    </label>
    <label>Mostrar eventos con
      <select name="indicador">
        <option value="">Cualquier estado</option>
        <option value="vendidos" ${param.indicador eq 'vendidos' ? 'selected' : ''}>Boletos vendidos</option>
        <option value="sinVender" ${param.indicador eq 'sinVender' ? 'selected' : ''}>Boletos sin vender</option>
        <option value="guardados" ${param.indicador eq 'guardados' ? 'selected' : ''}>Personas en «Mi lista»</option>
      </select>
    </label>
    <div class="ventas-acciones">
      <button class="button" type="submit">Buscar eventos</button>
      <a href="${panelVentas}">Limpiar filtros</a>
    </div>
  </form>

  <section class="ventas-seccion" aria-labelledby="resumen-ventas">
    <h2 id="resumen-ventas">
      <c:choose>
        <c:when test="${not empty seleccionado}"><c:out value="${seleccionado.evento}"/></c:when>
        <c:when test="${not empty param.eventoId}">Evento sin coincidencias</c:when>
        <c:otherwise>Resumen de ventas</c:otherwise>
      </c:choose>
    </h2>
    <c:if test="${not empty seleccionado}">
      <p>${seleccionado.funciones} funciones coinciden con los filtros. «Mi lista» cuenta personas por evento completo.</p>
    </c:if>
    <div class="ventas-indicadores">
      <article class="summary"><h3>Boletos vendidos</h3><strong>${resumen.vendidos}</strong></article>
      <article class="summary"><h3>Boletos sin vender</h3><strong>${resumen.sinVender}</strong></article>
      <c:if test="${not empty seleccionado}">
        <article class="summary"><h3>Personas en «Mi lista»</h3><strong>${seleccionado.guardados}</strong></article>
      </c:if>
      <article class="summary"><h3>Compras pagadas</h3><strong>${resumen.compras}</strong></article>
      <article class="summary"><h3>Ingresos por boletos</h3><strong><fmt:formatNumber value="${resumen.ingresos}" type="currency" currencyCode="MXN"/></strong></article>
    </div>
    <c:if test="${not empty seleccionado and resumen.vendidos + resumen.sinVender gt 0}">
      <div class="ventas-progreso">
        <label>Proporción de boletos vendidos
          <meter min="0" max="${resumen.vendidos + resumen.sinVender}" value="${resumen.vendidos}"></meter>
        </label>
      </div>
    </c:if>
  </section>

  <section class="ventas-seccion" aria-labelledby="eventos-ventas">
    <h2 id="eventos-ventas">Resultados por evento</h2>
    <c:choose>
      <c:when test="${empty ventasEventos}"><p class="notice">No hay eventos que coincidan con los filtros.</p></c:when>
      <c:otherwise>
        <div class="ventas-tabla">
          <table aria-labelledby="eventos-ventas">
            <thead><tr><th scope="col">Evento</th><th scope="col">Funciones</th><th scope="col">Vendidos</th><th scope="col">Sin vender</th><th scope="col">En «Mi lista»</th><th scope="col">Ingresos</th></tr></thead>
            <tbody>
              <c:forEach var="fila" items="${ventasEventos}">
                <c:url value="/admin/estadisticas" var="verEvento">
                  <c:param name="ciudad" value="${param.ciudad}"/>
                  <c:param name="sede" value="${param.sede}"/>
                  <c:param name="evento" value="${param.evento}"/>
                  <c:param name="fecha" value="${param.fecha}"/>
                  <c:param name="hora" value="${param.hora}"/>
                  <c:param name="indicador" value="${param.indicador}"/>
                  <c:param name="eventoId" value="${fila.id}"/>
                </c:url>
                <tr>
                  <th scope="row"><a href="<c:out value='${verEvento}'/>#resumen-ventas" ${fila.id eq seleccionado.id ? 'aria-current="true"' : ''}><c:out value="${fila.evento}"/></a></th>
                  <td>${fila.funciones}</td><td>${fila.vendidos}</td><td>${fila.sinVender}</td><td>${fila.guardados}</td>
                  <td><fmt:formatNumber value="${fila.ingresos}" type="currency" currencyCode="MXN"/></td>
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </div>
      </c:otherwise>
    </c:choose>
  </section>

  <c:if test="${not empty horarios}">
    <section class="ventas-seccion" aria-labelledby="horarios-ventas">
      <h2 id="horarios-ventas">Funciones del evento</h2>
      <div class="ventas-tabla">
        <table aria-labelledby="horarios-ventas">
          <thead><tr><th scope="col">Ciudad</th><th scope="col">Sede</th><th scope="col">Fecha</th><th scope="col">Hora de inicio</th></tr></thead>
          <tbody>
            <c:forEach var="horario" items="${horarios}">
              <tr><td><c:out value="${horario.ciudad}"/></td><td><c:out value="${horario.sede}"/></td><td><c:out value="${horario.fecha}"/></td><td><c:out value="${horario.inicio}"/></td></tr>
            </c:forEach>
          </tbody>
        </table>
      </div>
    </section>
  </c:if>

  <section class="ventas-seccion" aria-labelledby="zonas-ventas">
    <h2 id="zonas-ventas">Boletos por zona</h2>
    <c:choose>
      <c:when test="${empty ventasZonas}"><p class="notice">No hay boletos ni cupos registrados para estas funciones.</p></c:when>
      <c:otherwise>
        <div class="ventas-tabla">
          <table aria-labelledby="zonas-ventas">
            <thead><tr><th scope="col">Evento</th><th scope="col">Zona</th><th scope="col">Vendidos</th><th scope="col">Sin vender</th><th scope="col">Ingresos</th></tr></thead>
            <tbody>
              <c:forEach var="fila" items="${ventasZonas}">
                <tr>
                  <td><c:out value="${fila.evento}"/></td><th scope="row"><c:out value="${fila.zona}"/></th>
                  <td>${fila.vendidos}</td><td>${fila.sinVender}</td>
                  <td><fmt:formatNumber value="${fila.ingresos}" type="currency" currencyCode="MXN"/></td>
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </div>
      </c:otherwise>
    </c:choose>
  </section>
</main>
</body>
</html>
