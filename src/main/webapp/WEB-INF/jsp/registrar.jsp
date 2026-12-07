<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Registrar Maquinaria - UNDEXT S.A.S.</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>
<header>
    <h1>UNDEXT S.A.S.</h1>
    <p>Modulo de Gestion de Maquinaria - Registrar nueva maquinaria</p>
</header>
<main>
    <nav class="acciones">
        <a href="${pageContext.request.contextPath}/maquinaria">Ver listado de maquinaria (GET)</a>
        <a href="${pageContext.request.contextPath}/registrar.html" class="activo">Registrar nueva maquinaria (POST)</a>
    </nav>

    <c:if test="${not empty mensajeError}">
        <div class="mensaje-error">${mensajeError}</div>
    </c:if>

    <div class="tarjeta">
        <!--
            Esta vista JSP se muestra unicamente cuando el servlet
            MaquinariaServlet reenvia (forward) la peticion POST porque
            el formulario llego con campos obligatorios vacios. Se
            conservan los valores digitados usando Expression Language (EL)
            para que el aprendiz no tenga que volver a escribirlos.
        -->
        <form action="${pageContext.request.contextPath}/maquinaria" method="post">
            <div class="campo">
                <label for="tipo">Tipo de maquinaria *</label>
                <select id="tipo" name="tipo" required>
                    <option value="">Seleccione...</option>
                    <option value="Retroexcavadora" ${param.tipo == 'Retroexcavadora' ? 'selected' : ''}>Retroexcavadora</option>
                    <option value="Volqueta" ${param.tipo == 'Volqueta' ? 'selected' : ''}>Volqueta</option>
                    <option value="Compactadora" ${param.tipo == 'Compactadora' ? 'selected' : ''}>Compactadora</option>
                    <option value="Cargador" ${param.tipo == 'Cargador' ? 'selected' : ''}>Cargador</option>
                    <option value="Motoniveladora" ${param.tipo == 'Motoniveladora' ? 'selected' : ''}>Motoniveladora</option>
                </select>
            </div>

            <div class="campo">
                <label for="marca">Marca *</label>
                <input type="text" id="marca" name="marca" value="${param.marca}" placeholder="Ej: Caterpillar" required>
            </div>

            <div class="campo">
                <label for="modelo">Modelo *</label>
                <input type="text" id="modelo" name="modelo" value="${param.modelo}" placeholder="Ej: 420F" required>
            </div>

            <div class="campo">
                <label for="estado">Estado *</label>
                <select id="estado" name="estado" required>
                    <option value="">Seleccione...</option>
                    <option value="Disponible" ${param.estado == 'Disponible' ? 'selected' : ''}>Disponible</option>
                    <option value="En mantenimiento" ${param.estado == 'En mantenimiento' ? 'selected' : ''}>En mantenimiento</option>
                    <option value="Fuera de servicio" ${param.estado == 'Fuera de servicio' ? 'selected' : ''}>Fuera de servicio</option>
                </select>
            </div>

            <div class="campo">
                <label for="fechaRevision">Fecha de ultima revision</label>
                <input type="date" id="fechaRevision" name="fechaRevision" value="${param.fechaRevision}">
            </div>

            <button type="submit" class="btn">Registrar maquinaria</button>
        </form>
    </div>
</main>
</body>
</html>
