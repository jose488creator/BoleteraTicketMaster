<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<fmt:setLocale value="es_MX" />
<!doctype html>
<html lang="es-MX">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Orden de pago | Boletera</title>
  <link rel="stylesheet" href="<c:url value='/assets/boletera.css'><c:param name='v' value='panel-1'/></c:url>">
  <style>
    .orden-pago { max-width: 42rem; margin-block: 2rem; }
    dl > div { display: grid; grid-template-columns: 1fr 1fr; gap: 1rem; padding: .5rem 0; border-bottom: 1px solid var(--border); }
    dt { font-weight: 600; }
    dd { margin: 0; overflow-wrap: anywhere; }
    @media print {
      html { color-scheme: light; background: white; color: #151515; } .orden-pago { margin: 0; padding: 0; border: 0; background: white; box-shadow: none; }
      button { display: none; }
    }
  </style>
</head>
<body>
  <main class="wrap summary orden-pago">
    <h1>Orden de pago</h1>
    <%@ include file="orden-pago-detalle.jspf" %>
    <c:if test="${imprimirOrden}">
      <button class="button" type="button" id="imprimir-orden">Imprimir orden de Pago</button>
      <script src="<c:url value='/assets/orden-pago.js' />" defer></script>
    </c:if>
  </main>
</body>
</html>
