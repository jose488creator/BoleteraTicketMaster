<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="es-MX">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Mis boletos | Boletera</title>
  <link rel="stylesheet" href="<c:url value='/assets/boletera.css'><c:param name='v' value='panel-1'/></c:url>">
  <script src="<c:url value='/assets/boletos.js' />" defer></script>
</head>
<body>
  <%@ include file="cabecera.jspf" %>
  <main class="wrap content detail">
    <c:url value="/mis-pedidos" var="historial" />
    <c:url value="/mis-boletos" var="boletosUrl" />
    <a class="back" href="${historial}">← Volver a mis pedidos</a>
    <h1>Mis boletos</h1>
    <c:if test="${cancelacionSolicitada}"><p class="notice">Cancelación solicitada para este pedido.</p></c:if>
    <c:choose>
      <c:when test="${not empty errorBoletos}"><p class="notice" role="alert"><c:out value="${errorBoletos}" /></p></c:when>
      <c:when test="${empty boletos}">
        <p class="notice">Este pedido aún no tiene boletos para mostrar.</p>
        <form method="post" action="${boletosUrl}">
          <input type="hidden" name="orden" value="<c:out value='${orden}' />">
          <input type="hidden" name="token" value="<c:out value='${sessionScope.tokenSesion}' />">
          <button class="button" type="submit">Recuperar boletos</button>
        </form>
      </c:when>
      <c:otherwise>
        <div class="lista-boletos">
          <c:forEach var="boleto" items="${boletos}">
            <article class="boleto-digital">
              <header>
                <h2>${boleto.agrupado ? 'Boleto grupal' : 'Boleto'} <c:out value="${boleto.tipo}" /></h2>
                <p class="boleto-evento"><c:out value="${evento}" /></p>
              </header>
              <dl>
                <div><dt>Zona</dt><dd><c:out value="${boleto.zona}" /></dd></div>
                <div><dt>Hora de la función</dt><dd><c:out value="${boleto.horaInicio}" /> h</dd></div>
                <c:choose>
                  <c:when test="${boleto.agrupado}">
                    <div><dt>Personas</dt><dd><c:out value="${boleto.personas}" /></dd></div>
                    <div><dt>Asientos</dt><dd><c:out value="${empty boleto.asientos ? 'Sin asiento asignado' : boleto.asientos}" /></dd></div>
                  </c:when>
                  <c:when test="${not empty boleto.asiento}">
                    <div><dt>Fila</dt><dd><c:out value="${boleto.fila}" /></dd></div>
                    <div><dt>Asiento</dt><dd><c:out value="${boleto.asiento}" /></dd></div>
                  </c:when>
                </c:choose>
              </dl>
                
              <footer class="boleto-codigo">
                <c:if test="${not empty boleto.barras}">
                  <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 408 48" width="408" height="48" role="img" aria-label="Código de Barras ">
                    <rect width="408" height="48" fill="white" />
                    <path d="<c:out value='${boleto.barras}' />" fill="black" />
                  </svg>
                </c:if>
                <p><c:out value="${boleto.codigo}" /></p>
                <small></small>
              </footer>
                
              <div class="acciones-boleto">
                <button class="button" type="button" data-guardar-boleto>Guardar como imagen</button>
                <button class="button" type="button" data-imprimir-boleto>Imprimir</button>
                <p class="error-exportacion" role="status" hidden></p>
              </div>
            </article>
          </c:forEach>
        </div>
      </c:otherwise>
    </c:choose>
  </main>
</body>
</html>
