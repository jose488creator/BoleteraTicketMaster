<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<fmt:setLocale value="es_MX" />
<!doctype html>
<html lang="es-MX">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Cartelera | Boletera</title>
  <link rel="stylesheet" href="<c:url value='/assets/boletera.css'><c:param name='v' value='panel-1'/></c:url>">
</head>
<body>
  <%@ include file="cabecera.jspf" %>
  <main class="wrap cartelera">
    <section class="hero">
      <div class="hero-copy">
        <h1>Cartelera</h1>
        <p>Encuentra tu próxima función y elige tus boletos.</p>
      </div>
    </section>
    <section class="cartelera-funciones" aria-labelledby="funciones">
      <h2 id="funciones">Funciones en cartelera</h2>
      <c:if test="${not empty ciudades}">
        <form class="filtro-ciudad" method="get" action="${cartelera}">
          <label for="ciudad">Ciudad
            <select id="ciudad" name="ciudad">
              <option value="">Todas las ciudades</option>
              <c:forEach var="ciudad" items="${ciudades}">
                <option value="<c:out value='${ciudad}' />" ${ciudad eq ciudadSeleccionada ? 'selected' : ''}><c:out value="${ciudad}" /></option>
              </c:forEach>
            </select>
          </label>
          <button class="button" type="submit">Mostrar eventos</button>
        </form>
      </c:if>
      <c:choose>
        <c:when test="${not empty error}"><p class="notice" role="alert"><c:out value="${error}" /></p></c:when>
        <c:otherwise>
          <div class="filters" id="filtros" hidden>
            <label>Buscar <input id="buscar" type="search" placeholder="Evento, sede o ciudad"></label>
            <label>Categoría
              <select id="categoria">
                <option value="">Todas</option>
                <c:forEach var="categoria" items="${categorias}">
                  <c:if test="${categoria.nombre ne 'Conferencias'}">
                    <option value="${categoria.id}"><c:out value="${categoria.nombre}" /></option>
                  </c:if>
                </c:forEach>
              </select>
            </label>
          </div>
          <c:if test="${empty funciones}">
            <p class="notice">${empty ciudadSeleccionada ? 'Por ahora no hay funciones en cartelera.' : 'No hay funciones en cartelera para la ciudad seleccionada.'}</p>
          </c:if>
          <p id="sin-resultados" class="notice" role="status" hidden>No hay funciones que coincidan con la búsqueda.</p>
          <div class="lista-funciones">
            <c:forEach var="funcion" items="${funciones}">
              <c:url value="/eventos" var="detalle"><c:param name="funcion" value="${funcion.idFecha}" /></c:url>
              <article class="funcion-listada" data-funcion data-categoria="${funcion.idCategoria}">
                <div class="fecha-funcion">
                  <strong><fmt:formatDate value="${funcion.fecha}" pattern="dd" /></strong>
                  <fmt:formatDate value="${funcion.fecha}" pattern="MMM yyyy" />
                </div>
                <div class="datos-funcion">
                  <h3 data-busqueda><c:out value="${funcion.titulo}" /></h3>
                  <p data-busqueda><c:out value="${funcion.sede}" /> · <c:out value="${funcion.ciudad}" /></p>
                  <p><fmt:formatDate value="${funcion.hora}" pattern="HH:mm" /><c:if test="${not empty funcion.horaFin}"> a <fmt:formatDate value="${funcion.horaFin}" pattern="HH:mm" /></c:if> h · <c:out value="${funcion.categoria}" /></p>
                </div>
                <a class="button" href="${detalle}">Ver boletos<span class="sr-only"> para <c:out value="${funcion.titulo}" /></span></a>
              </article>
            </c:forEach>
          </div>
        </c:otherwise>
      </c:choose>
      <c:if test="${not empty sedes}">
        <section class="sedes-cartelera" aria-labelledby="sedes">
        </section>
      </c:if>
    </section>
  </main>
  <script src="<c:url value='/assets/busqueda.js'/>" defer></script>
  <script src="<c:url value='/assets/cartelera.js'><c:param name='v' value='por-palabras' /></c:url>" defer></script>
</body>
</html>
