<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>

<%@ include file="header.jsp" %>

<body>



<div id="messaggi">
        <c:if test="${not empty message}">
          <div class="alert alert-success">${message}</div>
        </c:if>
</div>



<br/><br/>


<div class="container" style="padding-top: 50px;">
    <h5>CARRERS - we're hiring!</h5>
    <!-- Barra di ricerca utenti -->
<div class="bg-light py-3">
  <div class="container">
    <form id="filtroUtentiForm" action="${pageContext.request.contextPath}/ricerca-utenti" class="d-flex flex-wrap align-items-center gap-2">

      <!-- Campo ricerca -->
      <div class="input-group flex-grow-1" style="min-width: 200px;">
        <input type="text" name="q" list="datalist-utenti" class="form-control" placeholder="Cerca utenti" onkeyup="ricerca(this.value, 'utenti')" value="${param.q}">
        <button type="submit" class="btn btn-outline-secondary">
          <i class="fas fa-search"></i>
        </button>
        <datalist id="datalist-utenti"></datalist>
      </div>

      <select
        name="ruolo"
        class="form-select form-select-sm col-auto"
        style="max-width: 200px;">
        <option value="" ${param.ruolo == null || param.ruolo == '' ? 'selected' : ''}>Tutti i ruoli</option>
        <c:forEach items="${listaRuoli}" var="ruolo">
          <option value="${ruolo.nome}" ${param.ruolo == ruolo.nome ? 'selected' : ''}>${ruolo.nome}</option>
        </c:forEach>
      </select>


      <select
        name="azienda"
        class="form-select form-select-sm col-auto"
        style="max-width: 200px;">
        <option value="" ${param.azienda == null || param.azienda == '' ? 'selected' : ''}>Tutte le aziende</option>
        <c:forEach items="${listaAziende}" var="azienda">
          <option value="${azienda}" ${param.azienda == azienda ? 'selected' : ''}>${azienda}</option>
        </c:forEach>
      </select>

      <!-- Bottone Cerca -->
      <button type="submit" class="btn btn-primary btn-sm col-auto">
        <i class="fas fa-search me-1"></i> Cerca
      </button>

    </form>
  </div>
</div>

    <div id="results" class="d-flex flex-wrap justify-content-center gap-4 mt-4">
    <c:forEach items="${utenti}" var="utente">


            <c:if test="${utente != null}">



    <div class="card" style="width: 18rem; margin-bottom: 20px;">
                   <div class="card-body">
                    <h5 class="card-title">${utente.nome} ${utente.cognome}</h5>
                    <p class="card-text">
                      <strong>Email:</strong> <a href="mailto:${utente.email}">${utente.email}</a><br/>
                      <strong>Ruolo:</strong> ${utente.ruolo.nome}<br/>
                      <strong>Azienda:</strong> <c:choose>
                        <c:when test="${not empty utente.nomeAzienda}">
                          ${utente.nomeAzienda}
                        </c:when>
                        <c:otherwise>
                          Non disponibile
                        </c:otherwise>
                      </c:choose><br/>
                      <strong>Sito Web:</strong> <c:choose>
                        <c:when test="${not empty utente.website}">
                          <a href="${utente.website}" target="_blank">${utente.website}</a>
                        </c:when>
                        <c:otherwise>
                          -
                        </c:otherwise>
                      </c:choose><br/>
                      <strong>Introduzione:</strong> ${utente.introduzione}
                    </p>

                    <div class="actions">
                      <sec:authorize access="hasAuthority('ROLE_ADMIN')">
                        <form action="${pageContext.request.contextPath}/eliminautente" method="post" onsubmit="return confirm('Sei sicuro di voler eliminare questo utente?');">
                          <input type="hidden" name="id" value="${utente.id}" />
                          <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                          <button type="submit" class="btn btn-danger btn-sm">Elimina</button>
                        </form>
                      </sec:authorize>
                    </div>
                  </div>
                </div>


            </c:if>
    </c:forEach>


<br />
    </div>
</div>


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
            xhr.open('GET', window.contextPath + '/ricerca-utenti?' + params, true);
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
                            html += '<div class="card" style="width: 18rem; margin-bottom: 20px;">';


                            html += '<div class="card-body">';


                            html += '<h5 class="card-title">' + escapeHtml(u.nome + ' ' + u.cognome) + '</h5>';

                            html += '<p class="card-text">';
                            html += '<strong>Email:</strong> <a href="mailto:' + escapeHtml(u.email) + '">' + escapeHtml(u.email) + '</a><br/>';
                            html += '<strong>Ruolo:</strong> ' + escapeHtml(u.ruolo) + '<br/>';
                            html += '<strong>Azienda:</strong> ' + escapeHtml(u.nomeAzienda || 'Non disponibile') + '<br/>';
                            html += '<strong>Sito Web:</strong> ';
                            if (u.website) {
                                html += '<a href="' + escapeHtml(u.website) + '" target="_blank">' + escapeHtml(u.website) + '</a>';
                            } else {
                                html += '-';
                            }
                            html += '<br/>';
                            html += '<strong>Introduzione:</strong> ' + escapeHtml(u.introduzione || '') + '</p>';


                            if (window.isAdmin === true) {
                                html += '<form action="' + window.contextPath + '/eliminautente" method="post" onsubmit="return confirm(\'Sei sicuro di voler eliminare questo utente?\');">';
                                html += '<input type="hidden" name="id" value="' + encodeURIComponent(u.id) + '" />';
                                html += '<input type="hidden" name="' + window.csrfParameter + '" value="' + window.csrfToken + '" />';
                                html += '<button type="submit" class="btn btn-danger btn-sm mt-2">Elimina</button>';
                                html += '</form>';
                            }

                            html += '</div>';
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
