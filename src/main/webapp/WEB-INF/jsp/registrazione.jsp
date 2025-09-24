<%--
  Created by IntelliJ IDEA.
  User: DELL
  Date: 20/08/2025
  Time: 17:00
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<html>
<head>
    <meta name="_csrf" content="${_csrf.token}"/>
    <meta name="_csrf_header" content="${_csrf.headerName}"/>

    <style>
        .btn-check:checked + .btn-outline-secondary {
            background-color: #4CAF50 !important; /* verde */
            color: white !important;
            border-color: #4CAF50 !important;
        }
    </style>


    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">


</head>
<body>
<div class="container my-3">
    <a href="${pageContext.request.contextPath}/login" class="btn btn-outline-primary">
        ← Torna indietro
    </a>
</div>

<div class="d-flex justify-content-center align-items-center min-vh-100" style="background-color: #eee; min-height: 100vh; padding-top: 80px;">


        <div class="container">
            <div class="row justify-content-center">
                <div class="col-12 col-md-10 col-lg-8">


                            <form:form class="bg-light p-4 rounded shadow" id="formRegistrazione"  modelAttribute="nuovoUtente" method="post" action="${pageContext.request.contextPath}/registrazione" >



                                            <c:if test="${not empty validationErrors}">
                                                <ul style="color:red;">
                                                    <c:forEach var="err" items="${validationErrors}">
                                                        <li>${err}</li>
                                                    </c:forEach>
                                                </ul>
                                            </c:if>

                        <h2 class="mb-4 text-center">Registrazione</h2>

                        <div class="row mb-3">
                            <div class="col-md-6">


                                <label for="nome" class="form-label">Nome</label>
                                <form:input path="nome" id="nome" cssClass="form-control" placeholder="Inserisci il tuo nome"/>
                                        <span class="error" id="error-nome" style="color: red;"></span>
                            </div>



                            <div class="col-md-6">
                                <label for="cognome" class="form-label">Cognome</label>
                                <form:input path="cognome" id="cognome" cssClass="form-control" placeholder="Inserisci il cognome"/>
                                <span class="error" id="error-cognome" style="color: red;"></span>

                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="email" class="form-label">Email</label>
                                <form:input path="email" id="email" cssClass="form-control" placeholder="Email" type="text"/>
                                <span class="error" id="error-email" style="color: red;"></span>
                            </div>
                            <div class="col-md-6">
                                <label for="password" class="form-label">Password</label>
                                <form:password path="password" id="password" cssClass="form-control" autocomplete="new-password" placeholder="Password"/>
                                <span class="error" id="error-password" style="color: red;"></span>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="website" class="form-label">Website/Portfolio (opzionale)</label>
                            <form:input path="website" id="website" cssClass="form-control" placeholder="https://portfolio.it"/>
                            <span class="error" id="error-website" style="color: red;"></span>
                        </div>

                        <div class="mb-3">
                            <label for="nomeAzienda" class="form-label">Nome Azienda (opzionale)</label>
                            <form:input path="nomeAzienda" id="nomeAzienda" cssClass="form-control"/>
                            <span class="error" id="error-nomeAzienda" style="color: red;"></span>
                        </div>

                        <div class="mb-3">
                            <label for="introduzione" class="form-label">Introduzione</label>
                            <form:textarea path="introduzione" id="introduzione" cssClass="form-control" rows="4"
                                           placeholder="Presentati..."></form:textarea>
                            <span class="error" id="error-introduzione" style="color: red;"></span>
                        </div>

                                <div class="mb-3">
                                    <label class="form-label">Ruolo</label><br/>
                                    <c:forEach var="ruolo" items="${listaRuoli}">
                                        <input type="radio" class="btn-check" name="ruolo" id="ruolo-${ruolo.nome}" value="${ruolo.nome}" autocomplete="off" />
                                        <label class="btn btn-outline-secondary btn-sm me-2 mb-2" for="ruolo-${ruolo.nome}">${ruolo.nome}</label>
                                    </c:forEach>
                                    <span class="error" id="error-ruolo" style="color: red;"></span>
                                </div>

                                <div class="text-center mt-4">
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                    <button type="submit" class="btn btn-primary px-4">Registrati</button>

                                </div>

                    </form:form>

                </div>
            </div>
        </div>

</div>


<font color="red">${message}</font>

</body>
<script>
    var contextPath = '${pageContext.request.contextPath}';
</script>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        var form = document.getElementById('formRegistrazione');

        form.addEventListener('submit', function(event) {
            event.preventDefault();
            console.log("Submit intercettato!");

            // token e header CSRF dai meta tag
            var token = document.querySelector('meta[name="_csrf"]').getAttribute('content');
            var header = document.querySelector('meta[name="_csrf_header"]').getAttribute('content');

            var ruoloRadio = document.querySelector('input[name="ruolo"]:checked');
            var ruoloNomeValue = ruoloRadio ? ruoloRadio.value : null;


            // console.log("Ruolo selezionato:", ruoloIdValue);

            var utenteData = {
                nome: document.getElementById('nome').value,
                cognome: document.getElementById('cognome').value,
                email: document.getElementById('email').value,
                password: document.getElementById('password').value,
                ruolo: ruoloNomeValue,
                website: document.getElementById('website').value,
                introduzione: document.getElementById('introduzione').value,
                nomeAzienda: document.getElementById('nomeAzienda').value
            };

            console.log('Dati preparati per la validazione:', utenteData);

            var xhr = new XMLHttpRequest();
            xhr.open('POST', contextPath+'/validate', true);
            xhr.setRequestHeader('Content-Type', 'application/json');
            xhr.setRequestHeader(header, token);

            xhr.onreadystatechange = function() {
                if (xhr.readyState === 4) {
                    if (xhr.status === 200) {
                        console.log('Risposta ricevuta. Status:', xhr.status);
                        console.log('Risposta completa:', xhr.responseText);

                        form.submit(); // validazione ok, invia il form
                    } else {
                        // pulisco errori precedenti
                        var errorSpans = document.querySelectorAll('.error');
                        errorSpans.forEach(function (span) {
                            span.textContent = '';
                        });

                        try {
                            var errors = JSON.parse(xhr.responseText);
                            for (var field in errors) {
                                var errorSpan = document.getElementById('error-' + field);
                                if (errorSpan) {
                                    errorSpan.textContent = errors[field];
                                }
                            }
                        } catch (e) {
                            console.error("Errore nel parsing della risposta JSON:", e);
                            alert("Errore di validazione. Controlla i dati inseriti.");
                        }
                    }
                }
            };

            xhr.onerror = function() {
                console.error('Errore nella comunicazione con il server.');
                alert('Errore nella comunicazione con il server.');
            };

            xhr.send(JSON.stringify(utenteData));
        });
    });
</script>

</html>
