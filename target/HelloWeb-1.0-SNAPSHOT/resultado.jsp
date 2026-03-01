<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:useBean id="est" class="modelo.Estudiante" scope="session" />

<jsp:setProperty name="est" property="nombre" param="nombre"/>
<%
    String fecha = request.getParameter("fecha");
    est.setFechaNacimiento(fecha);
%>

<jsp:useBean id="clock" class="java.util.Date" />

<!DOCTYPE html>
<html>
<head>
    <title>Resultado</title>
</head>
<body>

<h2>
<c:choose>
    <c:when test="${clock.hours < 12}">
        Buenos días
    </c:when>
    <c:when test="${clock.hours < 18}">
        Buenas tardes
    </c:when>
    <c:otherwise>
        Buenas noches
    </c:otherwise>
</c:choose>
</h2>

<p>Nombre: ${est.nombre}</p>
<p>Edad: ${est.edad} años</p>

</body>
</html>