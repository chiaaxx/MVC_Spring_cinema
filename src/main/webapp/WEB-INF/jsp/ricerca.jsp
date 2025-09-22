<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>

<%@ include file="header.jsp" %>

<style>
    .user-list {
        list-style-type: none;
        padding: 0;
    }
    .user-item {
        margin-bottom: 20px;
        padding: 10px;
        border: 1px solid #ddd;
        border-radius: 5px;
    }
    .actions {
        margin-top: 10px;
    }
    .actions input {
        margin-right: 5px;
    }
    a {
        color: blue;
    }
</style>

<body>




<div id="messaggi">
        <c:if test="${not empty message}">
          <div class="alert alert-success">${message}</div>
        </c:if>
</div>
<h1>CARRERS - we're hiring!</h1>

<br/><br/>

<ul class="user-list">

    <div class="togglecerca">

        <form id="filtroUtentiForm" action="/ricerca-utenti">

            <input type="text" name="q" list="datalist-utenti" placeholder="Cerca utenti" onkeyup="ricerca(this.value, 'utenti')" />
            <datalist id="datalist-utenti"></datalist>

            <select name="ruolo">
                <option value="">Tutti i ruoli</option>
                <c:forEach items="${listaRuoli}" var="ruolo">
                    <option value="${ruolo.nome}">${ruolo.nome}</option>
                </c:forEach>
            </select>

            <select name="azienda">
                <option value="">Tutte le aziende</option>
                <c:forEach items="${listaAziende}" var="azienda">
                    <option value="${azienda}">${azienda}</option>
                </c:forEach>
            </select>

            <button type="submit" >Cerca</button>
        </form>

    </div>

    <div id="results">
    <c:forEach items="${utenti}" var="utente">


            <c:if test="${utente != null}">

                    <li class="user-item">
                        <strong>First Name:</strong> ${utente.nome}<br/>
                        <strong>Last Name:</strong> ${utente.cognome}<br/>
                        <strong>Email:</strong>
                        <a href="mailto:${utente.email}">
                                ${utente.email}
                        </a><br/>
                        <strong>Website:</strong>
                        <c:choose>
                            <c:when test="${not empty utente.website}">
                                ${utente.website}
                            </c:when>
                            <c:otherwise>
                                -
                            </c:otherwise>
                        </c:choose><br/>

                        <strong>Ruolo:${utente.ruolo.nome}</strong>
                        <br/>
                        <strong>Introduzione:</strong> ${utente.introduzione}<br/>
                        <strong>Nome Azienda:</strong>
                        <c:choose>
                            <c:when test="${not empty utente.nomeAzienda}">
                                ${utente.nomeAzienda}
                            </c:when>
                            <c:otherwise>
                                Non disponibile
                            </c:otherwise>
                        </c:choose>

                        <div class="actions">
                          <sec:authorize access="hasAuthority('ROLE_ADMIN')">
                           <form action="${pageContext.request.contextPath}/eliminautente" method="post" style="display:inline;"
                                      onsubmit="return confirm('Sei sicuro di voler eliminare questo utente?');">
                                    <input type="hidden" name="id" value="${utente.id}" />
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                    <input type="submit" value="Elimina" />
                           </form>

                            </sec:authorize>

                        </div>
                    </li>
            </c:if>
    </c:forEach>
</ul>

<br />


</body>

<script>
    setTimeout(function() {
        var messaggi = document.getElementById('messaggi');
        if (messaggi) {
            messaggi.innerHTML = '';
        }
    }, 3000);
</script>

<script>

    window.csrfParameter = "${_csrf.parameterName}";          // Nome parametro CSRF
    window.csrfToken = "${_csrf.token}";                       // Token CSRF per form di eliminazione
    window.contextPath = "${pageContext.request.contextPath}"; // Path contestuale app
    window.isAdmin = ${pageContext.request.isUserInRole('ROLE_ADMIN')};

</script>

<script>
    document.addEventListener('DOMContentLoaded', function () {
        const form = document.getElementById('filtroUtentiForm');
        const resultsDiv = document.getElementById('results');

        function escapeHtml(text) {
            const div = document.createElement('div');
            div.innerText = text;
            return div.innerHTML;
        }

        form.addEventListener('submit', function(event) {
            event.preventDefault();

            const formData = new FormData(form);
            const params = new URLSearchParams(formData).toString();

            const xhr = new XMLHttpRequest();
            xhr.open('GET', form.action + '?' + params, true);
            xhr.responseType = 'json';

            xhr.onreadystatechange = function () {
                if (xhr.readyState === 4) {
                    if (xhr.status === 200) {
                        var utenti = xhr.response;

                        if (!utenti || utenti.length === 0) {
                            resultsDiv.innerHTML = '<h3 class="empty">Nessun utente trovato.</h3>';
                            return;
                        }

                        resultsDiv.innerHTML = '';

                        var html = '';

                        for (let u of utenti) {


                            html += '<div style="border: 1px solid #ccc; padding: 10px; margin: 10px 0;">';
                            html += '<h3>' + escapeHtml(u.nome + ' ' + u.cognome) + '</h3>';
                            html += '<p><strong>Email:</strong> <a href="mailto:' + u.email + '">' + escapeHtml(u.email) + '</a></p>';
                            html += '<p><strong>Ruolo:</strong> ' + escapeHtml(u.ruolo) + '</p>';
                            html += '<p><strong>Azienda:</strong> ' + escapeHtml(u.nomeAzienda || 'Non disponibile') + '</p>';
                            html += '<p><strong>Sito Web:</strong> ' + escapeHtml(u.website || '-') + '</p>';
                            html += '<p><strong>Introduzione:</strong> ' + escapeHtml(u.introduzione || '') + '</p>';

                            // Aggiungi form di eliminazione per admin
                            if (window.isAdmin === true) {
                                html += '<form action="' + window.contextPath + '/eliminautente" method="post" style="display:inline;">' +
                                    '<input type="hidden" name="id" value="' + encodeURIComponent(u.id) + '" />' +
                                    '<input type="hidden" name="' + window.csrfParameter + '" value="' + window.csrfToken + '" />' +
                                    '<button type="submit" onclick="return confirm(\'Sei sicuro di voler eliminare questo post?\');">Elimina</button>' +
                                    '</form>';

                            }

                            html += '</div>';
                        }

                        resultsDiv.innerHTML = html;

                    } else {
                        resultsDiv.innerHTML = '<h3 class="error">Errore nella ricerca.</h3>';
                        console.error('Errore AJAX:', xhr.statusText);
                    }
                }
            };

            xhr.send();
        });
    });
</script>

</html>
