<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="es-MX">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Mi lista | Boletera</title>
  <link rel="stylesheet" href="<c:url value='/assets/boletera.css'><c:param name='v' value='panel-1'/></c:url>">
</head>
<body>
  <%@ include file="cabecera.jspf" %>
  <main class="wrap content detail">
    <a class="back" href="${cartelera}">← Volver a la cartelera</a>
    <h1>Mi lista</h1>
    <c:choose>
      <c:when test="${empty eventosGuardados}">
        <p class="notice">Todavía no has guardado eventos.</p>
      </c:when>
      <c:otherwise>
        <div class="zones">
          <c:forEach var="evento" items="${eventosGuardados}">
            <article class="zone">
              <div>
                <h2><c:out value="${evento.titulo}" /></h2>
                <p><c:out value="${evento.categoria}" /></p>
              </div>
              <c:choose>
                <c:when test="${not empty evento.funcion}">
                  <c:url value="/eventos" var="detalle">
                    <c:param name="funcion" value="${evento.funcion}" />
                  </c:url>
                  <div><a class="button" href="${detalle}">Ver boletos</a></div>
                </c:when>
                <c:otherwise><p>Sin funciones en cartelera.</p></c:otherwise>
              </c:choose>
            </article>
          </c:forEach>
        </div>
      </c:otherwise>
    </c:choose>
  </main>
</body>
</html>
