<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<head>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>

<div class="d-flex justify-content-center align-items-center min-vh-100" style="background-color: #eee;">
    <form class="p-4 bg-light rounded shadow" style="width: 100%; max-width: 400px;" action="${pageContext.request.contextPath}/authenticateUser" method="post">
        <h1 class="mb-4">Careers</h1>


        <c:choose>
            <c:when test="${param.error == 'true'}">
                <div class="alert alert-danger" role="alert">
                    <c:out value="${param.message != null ? param.message : 'Credenziali errate. Riprova.'}" />
                </div>
            </c:when>
            <c:when test="${param.logout == 'true'}">
                <div class="alert alert-success" role="alert">
                    Logout effettuato con successo.
                </div>
            </c:when>
        </c:choose>


        <div class="mb-3">

            <label for="email" class="form-label">Email address</label>
            <input type="email" name="email" id="email" class="form-control" aria-describedby="emailHelp" placeholder="your email" />

        </div>

        <div class="mb-3">
            <label for="password" class="form-label">Password</label>
            <input type="password" name="password" id="password" class="form-control" placeholder="your password" />
        </div>
        <div class="text-center mt-3">
            <small class="text-muted">
                Non hai un account?
                <a href="${pageContext.request.contextPath}/registrazione" class="text-primary text-decoration-none">
                    Registrati
                </a>

            </small>
        </div>
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
        <div class="text-center mt-3">
            <input type="submit" class="btn btn-primary" value="Accedi" />
        </div>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>

