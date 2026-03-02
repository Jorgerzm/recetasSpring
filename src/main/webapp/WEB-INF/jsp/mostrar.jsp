<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"  uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mostrar Recetas | RecetasSpring</title>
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
    <div class="top-bar">
        <h1>Listado de recetas</h1>
        <span class="count">${fn:length(recetas)} receta${fn:length(recetas) == 1 ? '' : 's'}</span>
    </div>

    <div class="card">
        <c:choose>
            <c:when test="${empty recetas}">
                <div class="empty">
                    <span>🥘</span>
                    No hay recetas todavía.
                    <a href="${pageContext.request.contextPath}/recetas/insertar">¡Añade la primera!</a>
                </div>
            </c:when>
            <c:otherwise>
                <table>
                    <thead>
                        <tr>
                            <th>#ID</th>
                            <th>Nombre de la receta</th>
                            <th>Dificultad</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="receta" items="${recetas}">
                            <%-- Determinar clase CSS del badge según dificultad --%>
                            <c:set var="difLower" value="${fn:toLowerCase(receta.dificultad.dificultad)}"/>
                            <c:choose>
                                <c:when test="${fn:contains(difLower, 'f')}">
                                    <c:set var="badgeClass" value="badge-facil"/>
                                </c:when>
                                <c:when test="${difLower == 'normal'}">
                                    <c:set var="badgeClass" value="badge-normal"/>
                                </c:when>
                                <c:when test="${fn:contains(difLower, 'dif')}">
                                    <c:set var="badgeClass" value="badge-dificil"/>
                                </c:when>
                                <c:otherwise>
                                    <c:set var="badgeClass" value="badge-otro"/>
                                </c:otherwise>
                            </c:choose>
                            <tr>
                                <td class="id"><c:out value="${receta.id}"/></td>
                                <td><c:out value="${receta.nombre}"/></td>
                                <td>
                                    <span class="badge ${badgeClass}">
                                        <c:out value="${receta.dificultad.dificultad}"/>
                                    </span>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
    </div>
</main>

</body>
</html>