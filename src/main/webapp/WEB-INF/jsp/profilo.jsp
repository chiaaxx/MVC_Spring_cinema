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
<%@ include file="header.jsp" %>

<html>

<body>
<style>
    .btn-check:checked + .btn-outline-secondary {
        background-color: #4CAF50 !important; /* verde */
        color: white !important;
        border-color: #4CAF50 !important;
    }
</style>


<div class="d-flex justify-content-center align-items-center min-vh-100" style="background-color: #eee; min-height: 100vh; padding-top: 80px;">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-12 col-md-10 col-lg-8">

                <h2 class="mb-4 text-center">Profilo</h2>


                <form:form class="bg-light p-4 rounded shadow" id="formProfilo" modelAttribute="modificautente" method="post" servletRelativeAction="/profilo">

                    <form:hidden path="id" id="id" />

                    <c:if test="${not empty validationErrors}">
                        <ul class="text-danger">
                            <c:forEach var="err" items="${validationErrors}">
                                <li>${err}</li>
                            </c:forEach>
                        </ul>
                    </c:if>

                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="nome" class="form-label">Nome</label>
                            <form:input path="nome" id="nome" cssClass="form-control" placeholder="Inserisci il tuo nome"/>
                            <span class="error text-danger" id="error-nome"></span>
                        </div>
                        <div class="col-md-6">
                            <label for="cognome" class="form-label">Cognome</label>
                            <form:input path="cognome" id="cognome" cssClass="form-control" placeholder="Inserisci il cognome"/>
                            <span class="error text-danger" id="error-cognome"></span>
                        </div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="email" class="form-label">Email</label>
                            <form:input path="email" id="email" cssClass="form-control" placeholder="Email" autocomplete="off"/>
                            <span class="error text-danger" id="error-email"></span>
                        </div>
                        <div class="col-md-6">
                            <label for="password" class="form-label">Password (lascia vuoto se non vuoi cambiarla)</label>
                            <form:password path="password" id="password" cssClass="form-control" autocomplete="new-password" placeholder="Password"/>
                            <span class="error text-danger" id="error-password"></span>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label for="website" class="form-label">Website/Portfolio (opzionale)</label>
                        <form:input path="website" id="website" cssClass="form-control" placeholder="https://portfolio.it"/>
                        <span class="error text-danger" id="error-website"></span>
                    </div>

                    <div class="mb-3">
                        <label for="nomeAzienda" class="form-label">Nome Azienda (opzionale)</label>
                        <form:input path="nomeAzienda" id="nomeAzienda" cssClass="form-control"/>
                        <span class="error text-danger" id="error-nomeAzienda"></span>
                    </div>

                    <div class="mb-3">
                        <label for="introduzione" class="form-label">Introduzione</label>
                        <form:textarea path="introduzione" id="introduzione" cssClass="form-control" rows="4" placeholder="Presentati..."/>
                        <span class="error text-danger" id="error-introduzione"></span>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Ruolo</label><br/>
                        <c:forEach var="ruolo" items="${listaRuoli}">
                            <input type="radio" class="btn-check" path="ruolo" name="ruolo" id="ruolo-${ruolo.nome}" value="${ruolo.nome}" autocomplete="off"
                                   <c:if test="${ruolo.nome eq modificautente.ruolo}">checked</c:if> />
                            <label class="btn btn-outline-secondary btn-sm me-2 mb-2" for="ruolo-${ruolo.nome}">${ruolo.nome}</label>
                        </c:forEach>
                        <span class="error text-danger" id="error-ruolo"></span>
                    </div>

                    <div class="text-center mt-4">
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                         <button type="submit" class="btn btn-primary px-4">Salva</button>
                    </div>

                </form:form>
                    <form method="post" action="${pageContext.request.contextPath}/eliminautente" style="margin-top: 10px;" onsubmit="return confirm('Sei sicuro di voler eliminare il profilo?');">
                        <input type="hidden" name="id" value="${modificautente.id}" />
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                        <button type="submit" class="btn btn-danger px-4">Elimina Profilo</button>
                    </form>


            </div>
        </div>
    </div>
</div>
</body>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        var form = document.getElementById('formProfilo');
        console.log('form found:', form);
        form.addEventListener('submit', function(event) {
            event.preventDefault();

            var token = document.querySelector('meta[name="_csrf"]').getAttribute('content');
            var header = document.querySelector('meta[name="_csrf_header"]').getAttribute('content');


            var ruoloRadio = document.querySelector('input[name="ruolo"]:checked');
            var ruoloNomeValue = ruoloRadio ? ruoloRadio.value : null;


            var utenteData = {
                id: document.getElementById('id').value,
                nome: document.getElementById('nome').value,
                cognome: document.getElementById('cognome').value,
                password: document.getElementById('password').value,
                email: document.getElementById('email').value,
                website: document.getElementById('website').value,
                introduzione: document.getElementById('introduzione').value,
                nomeAzienda: document.getElementById('nomeAzienda').value,
                ruolo: ruoloNomeValue
            };
            console.log('Data to send:', utenteData);

            document.querySelectorAll('.error').forEach(span => span.textContent = '');

            var xhr = new XMLHttpRequest();
            xhr.open('POST', '${pageContext.request.contextPath}/validate', true);
            xhr.setRequestHeader('Content-Type', 'application/json');
            xhr.setRequestHeader(header, token);

            xhr.onreadystatechange = function() {
                if (xhr.readyState === 4) {
                    if (xhr.status === 200) {
                        console.log('Response status:', xhr.status);
                        console.log('Response text:', xhr.responseText);
                        // validazione corretta
                        form.submit();
                    } else {
                        try {
                            var errors = JSON.parse(xhr.responseText);
                            for (var field in errors) {
                                var errorSpan = document.getElementById('error-' + field);
                                if (errorSpan) {
                                    errorSpan.textContent = errors[field];
                                }
                            }
                        } catch (e) {
                            alert("Errore di validazione, controlla i dati inseriti.");
                        }
                    }
                }
            };

            xhr.onerror = function() {
                alert('Errore nella comunicazione con il server.');
            };

            xhr.send(JSON.stringify(utenteData));
        });
    });
</script>

</html>
