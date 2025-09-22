<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ include file="header.jsp" %>

<body>

<h2>Modifica Post</h2>

<form:form modelAttribute="postModifica" id="FormModificaPost" method="post" action="${pageContext.request.contextPath}/modificapost">
    <form:hidden path="id" />

    <div>
        <form:label path="titolo">Titolo:</form:label>
        <form:input path="titolo" id="titolo" />
        <span class="error" id="error-titolo"></span>
    </div>

    <div>
        <form:label path="testo">Testo:</form:label>
        <form:textarea path="testo" id="testo" rows="5" cols="40"></form:textarea>
        <span class="error" id="error-testo"></span>
    </div>


    <div>
        <form:label path="email">Inserisci email di contatto:</form:label>
        <form:input path="email" id="email" type="text"  />
        <span class="error" id="error-email"></span>
    </div>


    <div>
        <form:label path="pagamento">Pagamento (opzionale):</form:label>
        <form:input path="pagamento" id="pagamento" type="number" step="0.01" />
        <form:errors path="pagamento" cssClass="error" />
        <span class="error" id="error-pagamento"></span>

    </div>

    <div>
        <label>Ruoli:</label><br/>
        <c:forEach var="ruolo" items="${listaRuoli}">
        <label class="role-checkbox">
            <input type="checkbox" name="ruoli" value="${ruolo.id}" class="ruolo-checkbox"
                <c:if test="${postModifica.ruoli != null && postModifica.ruoli.contains(ruolo)}">checked</c:if>/>
            ${ruolo.nome}
        </label><br/>
        </c:forEach>

        <span class="error" id="error-ruoli"></span>
    </div>


    <div>
        <button type="submit">Salva</button>
    </div>
<input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

</form:form>

<a href="${pageContext.request.contextPath}/homepage">Annulla</a>

<style>
    .error { color: red; }
</style>

</body>
<script>
    document.addEventListener('DOMContentLoaded', function() {
        var form = document.getElementById('FormModificaPost');

        form.addEventListener('submit', function(event) {
            event.preventDefault();

            // token e header CSRF dai meta tag
            var token = document.querySelector('meta[name="_csrf"]').getAttribute('content');
            var header = document.querySelector('meta[name="_csrf_header"]').getAttribute('content');


            var postData = {
                id: document.getElementById('id').value,
                titolo: document.getElementById('titolo').value,
                testo: document.getElementById('testo').value,
                email: document.getElementById('email').value,
                pagamento: document.getElementById('pagamento').value ? parseFloat(document.getElementById('pagamento').value) : null,
                ruoli: []
            };

            // raccolgo i ruoli selezionati
            var ruoliChecked = document.querySelectorAll('input[name="ruoli"]:checked');
            ruoliChecked.forEach(function(checkbox) {
                postData.ruoli.push({ id: parseInt(checkbox.value) });
            });

            // chiamata ajax
            var xhr = new XMLHttpRequest();
            xhr.open('POST', '${pageContext.request.contextPath}/post/validate', true);
            xhr.setRequestHeader('Content-Type', 'application/json');
            xhr.setRequestHeader(header, token);

            xhr.onreadystatechange = function() {
                if (xhr.readyState === 4) {
                    if (xhr.status === 200) {
                        console.log('Successo.');
                        form.submit(); // invia il form solo se validazione ok
                    } else {
                        // errori
                        var errorSpans = document.querySelectorAll('.error');
                        errorSpans.forEach(function (span) {
                            span.textContent = '';
                        });

                        console.log('Risposta errore:', xhr);

                        var errors;
                        try {
                            errors = JSON.parse(xhr.responseText);
                        } catch (e) {
                            alert("Errore di validazione. Verifica i campi.");
                            return;
                        }

                        if (!errors || typeof errors !== 'object') {
                            alert("Errore di validazione. Verifica i campi.");
                            return;
                        }

                        for (var field in errors) {
                            var errorSpan = document.getElementById('error-' + field);
                            if (errorSpan) {
                                errorSpan.textContent = errors[field];
                            }
                        }
                    }
                }
            };

            xhr.onerror = function() {
                alert('Errore nella comunicazione con il server.');
            };

            xhr.send(JSON.stringify(postData));
        });
    });

</script>

</html>
