<%--
  Created by IntelliJ IDEA.
  User: DELL
  Date: 23/09/2025
  Time: 18:20
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="it">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Errore Generico</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body class="bg-light d-flex flex-column min-vh-100 justify-content-center align-items-center">

<div class="container text-center">
  <div class="card shadow p-4 text-center" style="max-width: 400px; margin: 0 auto;">
    <h1 class="display-4 text-danger">Oops!</h1>
    <h2 class="mb-3">Qualcosa è andato storto</h2>
    <p class="text-danger mb-4">
      ${errorMessage}
    </p>
    <a href="${pageContext.request.contextPath}/registrazione" class="btn btn-outline-primary btn-sm mx-auto d-block" style="max-width: 150px;">
      ← Torna alla homepage
    </a>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
