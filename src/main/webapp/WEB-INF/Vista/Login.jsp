<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="es-MX">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Proyecto de Nadia Ya | Jose G </title>
  <link rel="stylesheet" href="<c:url value='/assets/boletera.css'><c:param name='v' value='panel-1'/></c:url>">
</head>
<body>
  <%@ include file="cabecera.jspf" %>
  <main class="wrap content acceso">
      
    <h1>Iniciar Sesión</h1>
    <c:url value="/registro" var="registro" />
    <form class="summary login-form" action="${login}" method="post">
      <input type="hidden" name="token" value="<c:out value='${sessionScope.tokenSesion}' />">
      <c:if test="${param.registro eq 'ok'}"><p class="notice" role="status">Ya puedes iniciar sesión con tu cuenta.</p></c:if>
      <c:if test="${not empty error}"><p class="notice" role="alert"><c:out value="${error}" /></p></c:if>
      
      <label>Correo electrónico
        <input type="email" name="correo" autocomplete="username" maxlength="150" required>
      </label>
      <label>Contraseña
          
        <input type="password" name="contrasena" autocomplete="current-password" maxlength="256" required>
      </label>
      <button class="button" type="submit">Entrar</button>
      <p class="acceso-enlace">¿No tienes cuenta? <a href="${registro}">Crear cuenta</a></p>
    </form>
  </main>
</body>
</html>
