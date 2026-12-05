<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="es-MX">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Pago completado | Boletera</title>
  <link rel="stylesheet" href="<c:url value='/assets/boletera.css'><c:param name='v' value='panel-1'/></c:url>">
</head>
<body>
  <%@ include file="cabecera.jspf" %>
  <c:url value="/mis-pedidos" var="compras" />
  <main class="wrap content detail">
    <section class="summary" aria-labelledby="confirmacion">
      <h1 id="confirmacion">El pago se completó con éxito.</h1>
      <div class="acciones-pedido">
        <a class="button" href="${compras}">Ver mis compras</a>
        <a class="button" href="${cartelera}">Regresar al inicio</a>
      </div>
    </section>
  </main>
</body>
</html>
