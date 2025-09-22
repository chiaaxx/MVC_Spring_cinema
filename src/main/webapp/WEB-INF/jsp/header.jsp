<%--
  Created by IntelliJ IDEA.
  User: DELL
  Date: 21/08/2025
  Time: 17:23
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>




<html>
<head>
    <meta charset="UTF-8" />
    <meta name="_csrf" content="${_csrf.token}" />
    <meta name="_csrf_header" content="${_csrf.headerName}" />


    <title>Carrers</title>


    <%--per usare angularis--%>
    <script src="${pageContext.request.contextPath}/webjars/angularjs/1.4.8/angular.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="${pageContext.request.contextPath}/webjars/angularjs/1.4.8/angular-resource.js"></script>
    <script src="${pageContext.request.contextPath}/webjars/angularjs/1.4.8/angular-route.js"></script>
    <script src="${pageContext.request.contextPath}/resources/static/js/app.js"></script>
    <script src="${pageContext.request.contextPath}/resources/static/js/controller.js"></script>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/webjars/bootstrap/3.3.6/css/bootstrap.css">
    <script src="../../JS/ricerca.js"></script>

    <div class="container">
            <a class="logo" href="/homepage">Carrers</a>
            <nav class="nav-links">
                <a href="${pageContext.request.contextPath}/ricerca">Recruiting people</a>
                <a href="${pageContext.request.contextPath}/profilo">Profilo</a>
                <a href="${pageContext.request.contextPath}/post">Crea post</a>
                <form action="${pageContext.request.contextPath}/logout" method="post">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                    <button type="submit">Logout</button>
                </form>
            </nav>

    </div>



</head>
