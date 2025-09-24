<%--
  Created by IntelliJ IDEA.
  User: DELL
  Date: 23/09/2025
  Time: 18:17
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Errore 404 - Pagina non trovata</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body class="bg-light d-flex flex-column min-vh-100 justify-content-center align-items-center">

<div class="container text-center">
    <div class="card shadow p-4 text-center">
        <h1 class="display-4 text-warning">404</h1>
        <h2 class="mb-3">Pagina non trovata</h2>
        <p class="mb-4">La pagina che stai cercando potrebbe essere stata rimossa o non esiste.</p>
        <a href="${pageContext.request.contextPath}/registrazione" class="btn btn-outline-primary btn-sm mx-auto d-block" style="max-width: 150px;">
            ← Torna al login
        </a>
    </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
