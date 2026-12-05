<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="es-MX">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Crear cuenta | Boletera</title>
  <link rel="stylesheet" href="<c:url value='/assets/boletera.css'><c:param name='v' value='panel-1'/></c:url>">
</head>
<body>
  <%@ include file="cabecera.jspf" %>
  <main class="wrap content acceso">
    <h1>Crear cuenta</h1>
    <c:url value="/registro" var="registro" />
    <form class="summary login-form" action="${registro}" method="post">
      <input type="hidden" name="token" value="<c:out value='${sessionScope.tokenSesion}' />">
      <c:if test="${not empty error}"><p class="notice" role="alert"><c:out value="${error}" /></p></c:if>
      <label>Nombres y Apellidos
        <input type="text" name="nombre" autocomplete="name" maxlength="100" value="<c:out value='${nombre}' />" required>
      </label>
      <label>Correo electrónico
        <input type="email" name="correo" autocomplete="email" maxlength="150" value="<c:out value='${correo}' />" required>
      </label>
      <label>Número Telefonico
        <input type="tel" name="telefono" autocomplete="tel" maxlength="30" value="<c:out value='${telefono}' />">
      </label>
      <label>Contraseña (mínimo 8 caracteres)
        <input type="password" name="contrasena" autocomplete="new-password" minlength="15" maxlength="256" required>
      </label>
      <button class="button" type="submit">Crear cuenta</button>
      <p class="acceso-enlace">¿Ya tienes cuenta? <a href="${login}">Iniciar sesión</a></p>
    </form>
  </main>
</body>
</html>
