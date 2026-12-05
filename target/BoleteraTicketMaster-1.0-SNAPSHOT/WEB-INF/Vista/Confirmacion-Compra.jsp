<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<fmt:setLocale value="es_MX" />
<!doctype html>
<html lang="es-MX">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>${pasoPago ? 'Método de pago' : 'Revisión de boletos'} | Boletera</title>
  <link rel="stylesheet" href="<c:url value='/assets/boletera.css'><c:param name='v' value='panel-1'/></c:url>">
</head>
<body>
  <%@ include file="cabecera.jspf" %>
  <main class="wrap content detail">
    <c:url value="/eventos" var="detalle">
      <c:param name="funcion" value="${funcion.idFecha}" />
      <c:if test="${not festival}"><c:param name="zona" value="${zona.id}" /></c:if>
    </c:url>
    <a class="back" href="${detalle}">← Cambiar selección</a>
    <h1>${pasoPago ? 'Método de pago' : 'Revisión de boletos'}</h1>
    <section class="summary" aria-labelledby="evento">
      <h2 id="evento"><c:out value="${funcion.titulo}" /></h2>
      <p><fmt:formatDate value="${funcion.fecha}" pattern="d 'de' MMMM 'de' yyyy" /> · <fmt:formatDate value="${funcion.hora}" pattern="HH:mm" /> h<br><c:out value="${funcion.sede}" /> · <c:out value="${funcion.ciudad}" /></p>
      <dl>
        <div><dt>${festival ? 'Zona' : 'Sección'}</dt><dd><c:out value="${zona.nombre}" /></dd></div>
        <div><dt>Boletos</dt><dd><c:out value="${cantidad}" /></dd></div>
        <c:forEach var="fila" items="${filasSeleccionadas}">
          <div>
            <dt>Fila <c:out value="${fila.key}" /></dt>
            <dd>Asientos <c:forEach var="asiento" items="${fila.value}" varStatus="posicion"><c:if test="${not posicion.first}">, </c:if><c:out value="${asiento.numero}" /></c:forEach></dd>
          </div>
        </c:forEach>
        <div><dt>Precio por boleto</dt><dd>$<fmt:formatNumber value="${zona.precio}" minFractionDigits="2" maxFractionDigits="2" /> MXN</dd></div>
        <div class="total"><dt>Subtotal</dt><dd>$<fmt:formatNumber value="${subtotal}" minFractionDigits="2" maxFractionDigits="2" /> MXN</dd></div>
      </dl>
      <c:choose>
        <c:when test="${pasoPago}">
          <form class="admin-form" method="get" action="${cartelera}">
            <input type="hidden" name="funcion" value="${funcion.idFecha}">
            <input type="hidden" name="zona" value="${zona.id}">
            <input type="hidden" name="paso" value="pago">
            <c:if test="${festival}"><input type="hidden" name="cantidad" value="${cantidad}"></c:if>
            <c:forEach var="idAsiento" items="${asientosPago}">
              <input type="hidden" name="asiento" value="<c:out value='${idAsiento}' />">
            </c:forEach>
              
            <label>Método de pago
              <select name="metodo" required>
                <option value="">Selecciona un método</option>
                <option value="tarjeta" ${metodoPago eq 'tarjeta' ? 'selected' : ''}>Tarjeta Débito Crédito</option>
                <option value="transferencia" ${metodoPago eq 'transferencia' ? 'selected' : ''}>Transferencia</option>
                <option value="oxxo" ${metodoPago eq 'oxxo' ? 'selected' : ''}>Pago en efectivo vía OXXO</option>
              </select>
            </label>
              
            <button class="button" type="submit">Seleccionar método</button>
          </form>
          <c:if test="${not empty metodoPago}">
            <section class="admin-seccion" aria-labelledby="titulo-pago">
              <h3 id="titulo-pago">Pago de prueba</h3>
              <c:choose>
                <c:when test="${not empty pagoReferencia and not pagoVencido}">
                  <c:choose>
                    <c:when test="${metodoPago eq 'tarjeta'}">
                      <p class="notice" role="status">El pago se completó correctamente por $<fmt:formatNumber value="${pagoTotal}" minFractionDigits="2" maxFractionDigits="2" /> MXN.</p>
                    </c:when>
                    <c:otherwise>
                      <%@ include file="orden-pago-detalle.jspf" %>
                      <p>
                        <a class="button" href="<c:out value='${enlaceOrden}' />&amp;ordenFormato=imprimir" target="_blank" rel="noopener">Imprimir orden</a>
                        <a class="button" href="<c:out value='${enlaceOrden}' />&amp;ordenFormato=descargar">Descargar orden</a>
                      </p>
                    </c:otherwise>
                  </c:choose>
                </c:when>
                <c:otherwise>
                  <c:if test="${not empty param.orden}">
                    <p class="notice" role="status">${pagoVencido ? 'La orden de prueba venció.' : 'La orden de prueba ya no está disponible en esta sesión.'}</p>
                  </c:if>
                  <c:if test="${not empty errorPago}"><p class="notice" role="alert"><c:out value="${errorPago}" /></p></c:if>
                  <form class="admin-form" method="post" action="<c:out value='${rutaPago}' />">
                    <input type="hidden" name="token" value="<c:out value='${sessionScope.tokenSesion}' />">
                    <input type="hidden" name="metodo" value="<c:out value='${metodoPago}' />">
                    <c:if test="${metodoPago eq 'tarjeta'}">
                      <p id="tarjeta-prueba">Usa datos ficticios. Ingresa exactamente 16 dígitos.</p>
                      <label>Nombre del titular
                        <input type="text" name="titular" autocomplete="off" maxlength="100"  required>
                      </label>
                      <label>Correo Electronico
                          <input type="text" name="direccionDeCorreo" maxlength="30" requiered>
                      </label>
                      <label>Número de tarjeta
                        <input type="text" name="tarjeta" inputmode="numeric" autocomplete="off" minlength="16" maxlength="16" pattern="[0-9]{16}" aria-describedby="tarjeta-prueba" required>
                      </label>
                      <label>Fecha de expiración
                        <input type="month" name="expiracion" autocomplete="off" placeholder="AAAA-MM" required>
                      </label>
                      <label>Código de seguridad (CVV)
                        <input type="password" name="codigoSeguridad" inputmode="numeric" autocomplete="off" minlength="3" maxlength="4" pattern="[0-9]{3,4}" required>
                      </label>
                    </c:if>
                    <button class="button" type="submit">${metodoPago eq 'tarjeta' ? 'Simular pago' : 'Generar orden de prueba'}</button>
                  </form>
                </c:otherwise>
              </c:choose>
            </section>
          </c:if>
        </c:when>
        <c:otherwise>
          <p><a class="button" href="<c:out value='${rutaPago}' />">Continuar al método de pago</a></p>
        </c:otherwise>
      </c:choose>
      <a href="${cartelera}">Volver a la cartelera</a>
    </section>
  </main>
</body>
</html>
