<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<fmt:setLocale value="es_MX" />
<!doctype html>
<html lang="es-MX">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Mis pedidos | Boletera</title>
  <link rel="stylesheet" href="<c:url value='/assets/boletera.css'><c:param name='v' value='panel-1'/></c:url>">
  <script src="<c:url value='/assets/mis-pedidos.js' />" defer></script>
</head>
<body>
  <%@ include file="cabecera.jspf" %>
  <c:url value="/mis-pedidos" var="historial" />
  <c:url value="/mis-boletos" var="boletos" />
  <main class="wrap content detail" data-hora-servidor-ms="${horaServidorMs}">
    <h1>Mis pedidos</h1>
    <c:if test="${param.resultado eq 'solicitada'}">
      <p class="notice" role="status">Tu solicitud de cancelación quedó registrada.</p>
    </c:if>
    <c:if test="${param.resultado eq 'sin-cambio'}">
      <p class="notice" role="status">El pedido ya no admite una nueva solicitud de cancelación.</p>
    </c:if>
    <c:if test="${empty pedidos}"><p class="notice">Todavía no tienes pedidos.</p></c:if>
    <div class="zones">
      <c:forEach var="pedido" items="${pedidos}">
        <article class="summary">
          <h2><c:out value="${pedido.evento}" /></h2>
          <p><strong><c:out value="${pedido.estado}" /></strong></p>
          
          <dl>
            <div><dt>Fecha del pedido</dt><dd><fmt:formatDate value="${pedido.creado}" pattern="dd/MM/yyyy HH:mm" timeZone="America/Mexico_City" /></dd></div>
            <div><dt>Método de pago</dt><dd>${pedido.metodo eq 'oxxo' ? 'OXXO' : pedido.metodo eq 'transferencia' ? 'Transferencia' : 'Tarjeta'}</dd></div>
            <div><dt>Referencia</dt><dd><c:out value="${pedido.referencia}" /></dd></div>
            <div><dt>Importe</dt><dd>$<fmt:formatNumber value="${pedido.total}" minFractionDigits="2" maxFractionDigits="2" /> MXN</dd></div>
            <c:if test="${pedido.metodo ne 'tarjeta'}">
              <div><dt>Fecha límite</dt><dd><c:out value="${pedido.limite}" /> · Ciudad de México</dd></div>
            </c:if>
          </dl>
            
          <h3>Detalle del pedido</h3>
          <c:set var="detalle" value="${pedido.detalle}" />
          <c:choose>
            <c:when test="${not empty detalle}">
                
              <dl>
                <div><dt>Categoría</dt><dd><c:out value="${detalle.categoria}" /></dd></div>
                <div><dt>Boletos</dt><dd><c:out value="${detalle.cantidad}" /></dd></div>
                <div><dt>Sede</dt><dd><c:out value="${detalle.sede}" /></dd></div>
                
                <div>
                  <dt>${detalle.festival ? 'Inicio del evento' : 'Fecha y hora de la función'}</dt>
                  <dd><c:out value="${detalle.fecha}" /> · <c:out value="${detalle.inicio}" /><c:if test="${not detalle.festival and not empty detalle.fin}"> a <c:out value="${detalle.fin}" /></c:if> h</dd>
                </div>
                
                <c:choose>
                  <c:when test="${detalle.festival}">
                    <div><dt>Ciudad</dt><dd><c:out value="${detalle.ciudad}" /></dd></div>
                    <div><dt>Dirección</dt><dd><c:out value="${detalle.direccion}" /></dd></div>
                    <div><dt>Tipo de acceso</dt><dd><c:out value="${detalle.zona}" /></dd></div>
                  </c:when>
                  <c:otherwise>
                    <c:choose>
                        
                      <c:when test="${detalle.cine}">
                        <div><dt>Número de sala</dt><dd><c:out value="${detalle.numeroSala}" default="Sin registrar" /></dd></div>
                        <div><dt>Tipo de sala</dt><dd><c:out value="${detalle.zona}" /></dd></div>
                      </c:when>
                      <c:otherwise>
                        <div><dt>Zona</dt><dd><c:out value="${detalle.zona}" /></dd></div>
                      </c:otherwise>
                    </c:choose>
                    <div>
                      <dt>Asientos</dt>
                      <dd><c:choose>
                        <c:when test="${detalle.faltanAsientos}"><c:out value="${detalle.asientos}" /> (registro incompleto)</c:when>
                        <c:when test="${not empty detalle.asientos}"><c:out value="${detalle.asientos}" /></c:when>
                        <c:otherwise>Sin asiento asignado</c:otherwise>
                      </c:choose></dd>
                    </div>
                  </c:otherwise>
                </c:choose>
              </dl>
                
            </c:when>
            <c:otherwise><p>Los detalles de este pedido no están disponibles.</p></c:otherwise>
          </c:choose>
          <c:if test="${pedido.ordenDisponible}">
            <c:url value="/mis-pedidos" var="orden">
              <c:param name="orden" value="${pedido.id}" />
            </c:url>
            
            <p>
              <a class="button" href="<c:out value='${orden}' />&amp;ordenFormato=imprimir" target="_blank" rel="noopener">Imprimir orden</a>
              <a class="button" href="<c:out value='${orden}' />&amp;ordenFormato=descargar">Descargar orden</a>
            </p>
          </c:if>
          <div class="acciones-pedido" data-fin-funcion-ms="${pedido.finFuncionMs}">
              
          <c:if test="${pedido.pagada}">
            <form method="post" action="${boletos}">
              <input type="hidden" name="orden" value="<c:out value='${pedido.id}' />">
              <input type="hidden" name="token" value="<c:out value='${sessionScope.tokenSesion}' />">
              <button class="button" type="submit" ${pedido.accionesDisponibles ? '' : 'disabled'}>Ver mis boletos</button>
            </form>
          </c:if>
              
          <c:if test="${pedido.cancelable}">
            <form method="post" action="${historial}" data-solicitar-cancelacion>
              <input type="hidden" name="orden" value="<c:out value='${pedido.id}' />">
              <input type="hidden" name="token" value="<c:out value='${sessionScope.tokenSesion}' />">
              <input type="hidden" name="confirmarCancelacion" value="">
              <button class="button" type="submit" ${pedido.accionesDisponibles ? '' : 'disabled'}>Solicitar Cancelación</button>
            </form>
          </c:if>
          </div>
          <p class="notice cierre-pedido" data-aviso-cierre role="status" ${pedido.accionesDisponibles or not (pedido.pagada or pedido.cancelable) ? 'hidden' : ''}>${pedido.finFuncionMs gt 0 ? 'La función o el evento ya terminó.' : 'El horario de la función no está disponible.'}</p>
        </article>
      </c:forEach>
    </div>
    <dialog id="confirmar-cancelacion" class="summary dialogo-pedido" aria-labelledby="pregunta-cancelacion">
        
      <form method="dialog">
        <h2 id="pregunta-cancelacion">¿Estás seguro de que deseas cancelar?</h2>
        <p>Al aceptar, se enviará tu solicitud de cancelación.</p>
        <div class="acciones-pedido">
          <button class="button" value="si">Aceptar</button>
          <button class="button" value="no" autofocus>Cancelar</button>
        </div>
      </form>
    </dialog>
  </main>
</body>
</html>
