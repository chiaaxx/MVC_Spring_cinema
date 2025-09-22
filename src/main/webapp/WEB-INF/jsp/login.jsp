<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%--<%@ include file="header.jsp" %>--%>

<body>

<p>Benvenuto, ospite! Per favore fai il login.</p>

<h2>Login</h2>

<c:choose>
<c:when test="${param.error == 'true'}">
<div style="color: red;">Credenziali errate. Riprova.</div>
</c:when>
<c:when test="${param.logout == 'true'}">
<div style="color: green;">Logout effettuato con successo.</div>
</c:when>
<c:otherwise>



<c:if test="${param.logout == 'true'}">
<div style="color: green;">Logout effettuato con successo.</div>
</c:if>

<form action="${pageContext.request.contextPath}/authenticateUser" method="post">

    <label for="email">Email:</label>
    <input type="email" name="email" id="email" required /><br/>


    <label for="password">Password:</label>
    <input type="password" name="password" id="password" required /><br/>

    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
    <input type="submit" value="Accedi" />
</form>

<br/>

<a href="<%= request.getContextPath() %>/registrazione">Crea Account</a>
<a href="<%= request.getContextPath() %>/creaAdmin">Crea Admin</a>


</c:otherwise>
</c:choose>