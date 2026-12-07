<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Listado de Maquinaria - UNDEXT S.A.S.</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>
<header>
    <h1>UNDEXT S.A.S.</h1>
    <p>Modulo de Gestion de Maquinaria - Listado</p>
</header>
<main>
    <nav class="acciones">
        <a href="${pageContext.request.contextPath}/maquinaria" class="activo">Ver listado de maquinaria (GET)</a>
        <a href="${pageContext.request.contextPath}/registrar.html">Registrar nueva maquinaria (POST)</a>
    </nav>

    <c:if test="${not empty mensajeExito}">
        <div class="mensaje-exito">${mensajeExito}</div>
    </c:if>
    <c:if test="${not empty mensajeError}">
        <div class="mensaje-error">${mensajeError}</div>
    </c:if>

    <div class="tarjeta">
        <p style="margin-top:0;">
            Filtrar por estado (parametro GET <code>estado</code>):
        </p>
        <nav class="acciones">
            <a href="${pageContext.request.contextPath}/maquinaria"
               class="${empty filtroEstado ? 'activo' : ''}">Todas</a>
            <a href="${pageContext.request.contextPath}/maquinaria?estado=Disponible"
               class="${filtroEstado == 'Disponible' ? 'activo' : ''}">Disponible</a>
            <a href="${pageContext.request.contextPath}/maquinaria?estado=En mantenimiento"
               class="${filtroEstado == 'En mantenimiento' ? 'activo' : ''}">En mantenimiento</a>
        </nav>

        <table class="tabla-datos">
            <thead>
            <tr>
                <th>Codigo</th>
                <th>Tipo</th>
                <th>Marca</th>
                <th>Modelo</th>
                <th>Estado</th>
                <th>Ultima revision</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="m" items="${listaMaquinaria}">
                <tr>
                    <td>#${m.id}</td>
                    <td>${m.tipo}</td>
                    <td>${m.marca}</td>
                    <td>${m.modelo}</td>
                    <td>
                        <c:choose>
                            <c:when test="${m.estado == 'Disponible'}">
                                <span class="badge disponible">${m.estado}</span>
                            </c:when>
                            <c:when test="${m.estado == 'En mantenimiento'}">
                                <span class="badge mantenimiento">${m.estado}</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge otro">${m.estado}</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td>${m.fechaRevision}</td>
                </tr>
            </c:forEach>
            <c:if test="${empty listaMaquinaria}">
                <tr>
                    <td colspan="6" style="text-align:center; color: var(--texto-suave);">
                        No hay maquinaria registrada con este filtro.
                    </td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>
</main>
</body>
</html>
