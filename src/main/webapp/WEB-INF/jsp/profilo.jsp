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
<h1>
    Profilo
</h1>

<c:if test="${not empty validationErrors}">
    <ul style="color:red;">
        <c:forEach var="err" items="${validationErrors}">
            <li>${err}</li>
        </c:forEach>
    </ul>
</c:if>

<form:form id="formProfilo" modelAttribute="modificautente" method="post" servletRelativeAction="/profilo" >


     <form:hidden path="id" id="id" />

    <table>
        <tr>
            <td>Nome:</td>
            <td><form:input path="nome" id="nome"/>
            <span class="error" id="error-nome" style="color:red"></span></td>

        </tr>
        <tr>
            <td>Cognome:</td>
            <td><form:input path="cognome" id="cognome"/>
            <span class="error" id="error-cognome" style="color:red"></span></td>

        </tr>

        <tr>
            <td>Password (lascia vuoto se non vuoi cambiarla):</td>
            <td><form:password path="password" autocomplete="new-password" id="password" />
            <span class="error" id="error-password" style="color:red"></span></td>

        </tr>
        <tr>
            <td>Email:</td>
            <td><form:input path="email" autocomplete="off" id="email"/>
              <span class="error" id="error-email" style="color:red"></span></td>

        </tr>
        <tr>
        <tr>
            <td>Website:</td>
            <td><form:input path="website" id="website" />
             <span class="error" id="error-website" style="color:red"></span></td>

        </tr>
        <tr>
            <td>Nome Azienda:</td>
            <td><form:input path="nomeAzienda" id="nomeAzienda" />
             <span class="error" id="error-nomeAzienda"></span></td>

        </tr>
        <tr>
            <td>Introduzione:</td>
            <td><form:textarea path="introduzione" id="introduzione" rows="5" cols="40"></form:textarea>
                <span class="error" id="error-introduzione"></span>
        </tr>

        <tr>

        <tr>
            <td>Ruolo:</td>
            <td>
                <c:forEach var="ruolo" items="${listaRuoli}">
                     <label class="role-button ${ruolo.nome eq modificautente.ruolo ? 'selected' : ''}" onclick="selectRole(this)">
                         <form:radiobutton path="ruolo" value="${ruolo.nome}" />
                            ${ruolo.nome}
                    </label>
                </c:forEach>
                 <span class="error" id="error-ruolo"></span>
            </td>
        </tr>

        </td>
        </tr>
        <tr>
            <td colspan="2" style="text-align: center;">
              <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />


                <form:button>Salva</form:button>
            </td>
        </tr>

        <style>
            .role-button {
                display: inline-block;
                padding: 8px 16px;
                margin: 4px;
                border: 1px solid #aaa;
                border-radius: 4px;
                background-color: #f0f0f0;
                cursor: pointer;
            }

            .role-button input[type="radio"] {
                display: none;
            }

            .role-button.selected {
                background-color: #4CAF50;
                color: white;
                border-color: #4CAF50;
            }
        </style>

        <script>
            function selectRole(labelElement) {
                let labels = document.querySelectorAll('.role-button');
                labels.forEach(label => label.classList.remove('selected'));
                labelElement.classList.add('selected');
            }
        </script>


    </table>
</form:form>
<a href="${pageContext.request.contextPath}/homepage">Annulla</a>

<font color="red">${message}</font>


</body>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        var form = document.getElementById('formProfilo');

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


            document.querySelectorAll('.error').forEach(span => span.textContent = '');

            var xhr = new XMLHttpRequest();
            xhr.open('POST', '/validate', true);
            xhr.setRequestHeader('Content-Type', 'application/json');
            xhr.setRequestHeader(header, token);

            xhr.onreadystatechange = function() {
                if (xhr.readyState === 4) {
                    if (xhr.status === 200) {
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
