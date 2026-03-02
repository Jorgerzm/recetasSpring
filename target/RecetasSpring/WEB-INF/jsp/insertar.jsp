<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"  uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Insertar Receta | RecetasSpring</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<header>
    <span class="logo">🍽️ RecetasSpring</span>
    <nav>
        <a href="${pageContext.request.contextPath}/recetas/insertar"
           class="${paginaActiva == 'insertar' ? 'active' : ''}">Insertar</a>
        <a href="${pageContext.request.contextPath}/recetas/mostrar"
           class="${paginaActiva == 'mostrar' ? 'active' : ''}">Mostrar</a>
    </nav>
    <div class="user-info">
        <span>👤 <c:out value="${pageContext.request.userPrincipal.name}"/></span>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout">Cerrar sesión</a>
    </div>
</header>
<main>
    <h1>Nueva receta</h1>

    <%-- Mensaje de éxito (flash attribute desde RedirectAttributes) --%>
    <c:if test="${not empty mensajeOk}">
        <div class="alert alert-ok">
            <c:out value="${mensajeOk}"/>
        </div>
    </c:if>

    <%-- Mensaje de error --%>
    <c:if test="${not empty mensajeError}">
        <div class="alert alert-err">
            <c:out value="${mensajeError}"/>
        </div>
    </c:if>
    <div class="card">
        <form method="POST"
              action="${pageContext.request.contextPath}/recetas/insertar">

            <%-- Token CSRF obligatorio con Spring Security --%>
            <input type="hidden"
                   name="${_csrf.parameterName}"
                   value="${_csrf.token}"/>
            <div class="form-group">
                <label for="nombre">Nombre de la receta</label>
                <input type="text"
                       id="nombre"
                       name="nombre"
                       placeholder="Ej: Paella valenciana"
                       required
                       maxlength="100"
                       autocomplete="off"/>
            </div>
            <div class="form-group">
                <label for="dificultad">Dificultad</label>
                <select id="dificultad" name="dificultad" required>
                    <option value="" disabled selected>— Selecciona una dificultad —</option>
                    <c:forEach var="dif" items="${dificultades}">
                        <option value="${dif.id}">
                            <c:out value="${dif.dificultad}"/>
                        </option>
                    </c:forEach>
                    <c:if test="${empty dificultades}">
                        <option disabled>⚠ No hay dificultades en la BD</option>
                    </c:if>
                </select>
            </div>

            <button type="submit" class="btn">Guardar receta</button>
        </form>
    </div>
</main>

</body>
</html>