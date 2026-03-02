<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Iniciar sesión | RecetasSpring</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="login-page">

<div class="login-container">
    <div class="login-card">
        <div class="login-logo">🍽️</div>
        <h1>RecetasSpring</h1>
        <p class="login-subtitle">Inicia sesión para continuar</p>
        <c:if test="${param.error != null}">
            <div class="alert alert-err">Credenciales incorrectas. Inténtalo de nuevo.</div>
        </c:if>
        <c:if test="${param.logout != null}">
            <div class="alert alert-ok">✔ Has cerrado sesión correctamente.</div>
        </c:if>

        <form method="POST" action="${pageContext.request.contextPath}/login">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

            <div class="form-group">
                <label for="username">Usuario</label>
                <input type="text" id="username" name="username"
                       placeholder="admin" required autocomplete="username"/>
            </div>
            <div class="form-group">
                <label for="password">Contraseña</label>
                <input type="password" id="password" name="password"
                       placeholder="••••••••" required autocomplete="current-password"/>
            </div>

            <button type="submit" class="btn">Entrar</button>
        </form>

        <p class="login-hint">Usuarios de prueba: <strong>admin</strong> / admin123</p>
    </div>
</div>

</body>
</html>