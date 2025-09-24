<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ include file="header.jsp" %>

<body>

<style>
    .btn-check:checked + .btn-outline-secondary {
        background-color: #4CAF50 !important;
        color: white !important;
        border-color: #4CAF50 !important;
    }

    .error {
        color: red;
        font-size: 0.9em;
    }
</style>

<div class="d-flex justify-content-center align-items-center min-vh-100" style="background-color: #f8f9fa; padding-top: 80px;">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-12 col-md-10 col-lg-8">

                <h2 class="mb-4 text-center">Modifica Post</h2>

             <c:if test="${not empty errorMessage}">
                    <div id="flash-message" class="alert alert-danger text-center">
                        ${errorMessage}
                    </div>
                </c:if>
                <form:form modelAttribute="postModifica" id="FormModificaPost"
                           method="post" class="bg-light p-4 rounded shadow"
                           action="${pageContext.request.contextPath}/modificapost">

                    <form:hidden path="id" />

                    <div class="mb-3">
                        <form:label path="titolo" cssClass="form-label">Titolo</form:label>
                        <form:input path="titolo" id="titolo" cssClass="form-control" />
                        <span class="error" id="error-titolo"></span>
                    </div>

                    <div class="mb-3">
                        <form:label path="testo" cssClass="form-label">Testo</form:label>
                        <form:textarea path="testo" id="testo" rows="5" cssClass="form-control"/>
                        <span class="error" id="error-testo"></span>
                    </div>

                    <div class="mb-3">
                        <form:label path="email" cssClass="form-label">Email di contatto</form:label>
                        <form:input path="email" id="email" cssClass="form-control" />
                        <span class="error" id="error-email"></span>
                    </div>

                    <div class="mb-3">
                        <form:label path="pagamento" cssClass="form-label">Pagamento (opzionale)</form:label>
                        <form:input path="pagamento" id="pagamento" type="number" step="0.01" cssClass="form-control" />
                        <form:errors path="pagamento" cssClass="error" />
                        <span class="error" id="error-pagamento"></span>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Ruoli</label><br/>
                        <c:forEach var="ruolo" items="${listaRuoli}">
                            <div class="form-check form-check-inline">
                                <input class="form-check-input ruolo-checkbox" type="checkbox" name="ruoli"
                                       value="${ruolo.id}" id="ruolo-${ruolo.id}"
                                       <c:if test="${postModifica.ruoli != null && postModifica.ruoli.contains(ruolo)}">checked</c:if> />
                                <label class="form-check-label" for="ruolo-${ruolo.id}">${ruolo.nome}</label>
                            </div>
                        </c:forEach>
                        <span class="error d-block mt-2" id="error-ruoli"></span>
                    </div>

                    <div class="text-center">
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                        <button type="submit" class="btn btn-primary px-4">Salva</button>
                        <a href="${pageContext.request.contextPath}/homepage" class="btn btn-secondary ms-2">Annulla</a>
                    </div>

                </form:form>

            </div>
        </div>
    </div>
</div>




<style>
    .error { color: red; }
</style>

</body>
<script>
    document.addEventListener('DOMContentLoaded', function() {
        var flash = document.getElementById('flash-message');
        if (flash) {
            setTimeout(function() {
                flash.style.opacity = '0';
                setTimeout(function() {
                    if(flash.parentNode) {
                        flash.parentNode.removeChild(flash);
                    }
                }, 500);
            }, 3000);
        }
    });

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
