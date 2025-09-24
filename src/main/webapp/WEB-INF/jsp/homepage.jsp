
<%--
    Placing JSP files under a directory within the WEB-INF folder limits
    their accessibility only through Controller beans.
    Hence, users won’t be able to type names of those JSPs in the browser’s
    URL bar to access them directly, bypassing the Controller logic.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="header.jsp" %>
<script src="${pageContext.request.contextPath}/js/ricerca.js"></script>



<body>
<div id="messaggi">
  <!-- Messaggi operazione -->
        <c:if test="${not empty message}">
            <div class="alert alert-success" id="flash-message">
                ${message}
            </div>
        </c:if>
</div>


    <div class="container" style="padding-top: 50px;">
        <!-- Se l'utente è loggato visualizza la sua homepage -->
        <sec:authorize access="isAuthenticated()">



        <!-- Bacheca post -->

    <h3>Post</h3>


            <!-- Barra di ricerca -->
            <div class="bg-light py-3">
  <div class="container">
    <form id="filtroForm" action="${pageContext.request.contextPath}/ricerca-filtrata" class="d-flex flex-wrap align-items-center gap-2">

      <!-- Campo ricerca -->
      <div class="input-group flex-grow-1" style="min-width: 200px;">
        <input type="text" name="q" list="ricerca-datalist" class="form-control" placeholder="Esplora..." value="${param.q}" onkeyup="ricerca(this.value, 'post')">
        <button type="submit" class="btn btn-outline-secondary">
          <i class="fas fa-search"></i>
        </button>
        <datalist id="ricerca-datalist"></datalist>
      </div>

      <!-- Pagamento Min -->
      <input
        type="number" class="form-control form-control-sm col-auto" name="pagamentoMin" placeholder="Pagamento min" value="${param.pagamentoMin}" min="0" step="0.01" style="max-width: 120px;">

      <!-- Pagamento Max -->
      <input type="number" class="form-control form-control-sm col-auto" name="pagamentoMax" placeholder="Pagamento max" value="${param.pagamentoMax}" min="0" step="0.01" style="max-width: 120px;">



      <!-- Ordina per data -->
      <select
        name="ordineData"
        class="form-select form-select-sm col-auto"
        style="max-width: 150px;">
        <option value="" ${param.ordineData == null || param.ordineData == '' ? 'selected' : ''}>Ordina per data</option>
        <option value="desc" ${param.ordineData == 'desc' ? 'selected' : ''}>Dal più recente</option>
        <option value="asc" ${param.ordineData == 'asc' ? 'selected' : ''}>Dal più vecchio</option>
      </select>

      <!-- Ordina per pagamento -->
      <select
        name="ordinePagamento"
        class="form-select form-select-sm col-auto"
        style="max-width: 150px;">
        <option value="" ${param.ordinePagamento == null || param.ordinePagamento == '' ? 'selected' : ''}>Ordina per pagamento</option>
        <option value="asc" ${param.ordinePagamento == 'asc' ? 'selected' : ''}>Dal più economico</option>
        <option value="desc" ${param.ordinePagamento == 'desc' ? 'selected' : ''}>Dal più costoso</option>
      </select>

      <button type="submit" class="btn btn-primary btn-sm col-auto">
        <i class="fas fa-search me-1"></i> Filtra
      </button>

    </form>
  </div>
</div>



        <!-- lista dei Post -->

        <div id="results" class="d-flex flex-wrap gap-3">

            <c:choose>
                <c:when test="${empty listaPost}">
                    <h3 class="empty">Nessun risultato.</h3>
                </c:when>
                <c:otherwise>


              <c:forEach var="post" items="${listaPost}">


                    <div class="toast show position-relative" role="alert" aria-live="assertive" aria-atomic="true" style="min-width: 30%; max-width: 30%;">

                        <!-- Pulsante elimina X in alto a destra -->


                        <div class="toast-header position-relative">
                         <div class="d-flex flex-grow-1 justify-content-between align-items-center pe-4">
                            <strong class="me-auto">${post.titolo}</strong>
                            <small>${post.datadicreazione}</small>
                            </div>
                             <c:if test="${post.emailAutore == emailUtenteLoggato}">

                            <form action="${pageContext.request.contextPath}/eliminapost" method="post" class="position-absolute top-0 end-0 m-2" onsubmit="return confirm('Sei sicuro di voler eliminare questo post?');">
                                <input type="hidden" name="id" value="${post.id}" />
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                <button type="submit" class="btn-close" aria-label="Close"></button>
                            </form>
                        </c:if>

                        <sec:authorize access="hasRole('ROLE_ADMIN')">

                                <form action="${pageContext.request.contextPath}/eliminapost" method="post" class="position-absolute top-0 end-0 m-2" onsubmit="return confirm('Sei sicuro di voler eliminare questo post?');">
                                    <input type="hidden" name="id" value="${post.id}" />
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                    <button type="submit" class="btn-close" aria-label="Close"></button>
                                </form>

                        </sec:authorize>
                        </div>



                           <div class="toast-body">
                                <p><strong>Testo:</strong> ${post.testo}</p>
                                <p><strong>Contattare:</strong> ${post.email}</p>
                                <p><strong>Pagamento:</strong>
                                    <c:choose>
                                        <c:when test="${not empty post.pagamento}">
                                            € ${post.pagamento}
                                        </c:when>
                                        <c:otherwise>
                                            Da richiedere
                                        </c:otherwise>
                                    </c:choose>
                                </p>


                            <div style="display: flex; justify-content: space-between; align-items: center; margin-top: 1rem;">
                               <a style="text-decoration:none;" href="mailto:${post.email}?subject=Contatto%20dal%20sito&body=Ciao,%20sono%20interessato%20al%20tuo%20post%20intitolato%20'${post.titolo}'." target="_blank">Contatta via email</a>
                                <c:if test="${post.emailAutore == emailUtenteLoggato}">
                                <a href="${pageContext.request.contextPath}/modificapost?id=${post.id}" style="text-decoration:none;">Modifica</a>
                                </c:if>
                            </div>

                            </div>


                    </div>
                </c:forEach>
             </c:otherwise>
            </c:choose>
        </div>

        </sec:authorize>
    </div>



<script>
    window.emailUtenteLoggato = "${emailUtenteLoggato}";      // Email utente loggato, da confrontare con post.emailAutore
    window.csrfParameter = "${_csrf.parameterName}";          // Nome parametro CSRF
    window.csrfToken = "${_csrf.token}";                       // Token CSRF per form di eliminazione
    window.contextPath = "${pageContext.request.contextPath}"; // Path contestuale app
    window.isAdmin = ${pageContext.request.isUserInRole('ROLE_ADMIN')};

</script>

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



    document.addEventListener('DOMContentLoaded', function () {
        const form = document.getElementById('filtroForm');
        const resultsDiv = document.getElementById('results');



        // Funzione per escapare testo e prevenire problemi di HTML injection
        function escapeHtml(text) {
            const div = document.createElement('div');
            div.innerText = text;
            return div.innerHTML;
        }

        form.addEventListener('submit', function(event) {
            event.preventDefault(); // blocca submit classico

            const formData = new FormData(form);
            const params = new URLSearchParams(formData).toString();

            const xhr = new XMLHttpRequest();
            xhr.open('GET', form.action + '?' + params, true);
            xhr.responseType = 'json';

            xhr.onreadystatechange = function () {
                if (xhr.readyState === 4) {
                    if (xhr.status === 200) {
                        var posts = xhr.response;


                        if (!posts || posts.length === 0) {
                            resultsDiv.innerHTML = '<h3 class="empty">Nessun risultato.</h3>';
                            return;
                        }

                        // Svuota contenuto precedente
                        resultsDiv.innerHTML = '';

                        var contenuto = '';  // contenuto che serve per caricare la lista di div di posts;

                        for (var i = 0; i < posts.length; i++) {
                            var post = posts[i];

                            var dataFormattata = post.datadicreazione ? new Date(post.datadicreazione).toLocaleDateString("it-IT") : "Data non disponibile";
                            var mailtoBody = encodeURIComponent("Ciao, sono interessato al tuo post intitolato '" + (post.titolo || "") + "'.");

                            contenuto += '<div class="toast show position-relative" role="alert" aria-live="assertive" aria-atomic="true" style="min-width: 30%; max-width: 30%; margin-bottom: 1rem;">';




                            contenuto += '  <div class="toast-header position-relative">';

                            // Contenitore flessibile per titolo + data
                            contenuto += '  <div class="d-flex flex-grow-1 justify-content-between align-items-center pe-4">';
                            contenuto += '    <strong class="me-auto">' + escapeHtml(post.titolo || "Titolo non disponibile") + '</strong>';
                            contenuto += '    <small class="text-muted ms-2">' + escapeHtml(dataFormattata) + '</small>';
                            contenuto += '  </div>';
                            // Bottone elimina se il post appartiene all'utente loggato
                            if (post.emailAutore === window.emailUtenteLoggato) {
                                contenuto += '<form action="' + window.contextPath + '/eliminapost" method="post" class="position-absolute top-0 end-0 m-2" onsubmit="return confirm(\'Sei sicuro di voler eliminare questo post?\');">' +
                                    '<input type="hidden" name="id" value="' + encodeURIComponent(post.id) + '" />' +
                                    '<input type="hidden" name="' + window.csrfParameter + '" value="' + window.csrfToken + '" />' +
                                    '<button type="submit" class="btn-close" aria-label="Close"></button>' +
                                    '</form>';
                            }

                            // Bottone elimina per admin
                            if (window.isAdmin === true) {
                                contenuto += '<form action="' + window.contextPath + '/eliminapost" method="post" class="position-absolute top-0 end-0 m-2" onsubmit="return confirm(\'Sei sicuro di voler eliminare questo post?\');">' +
                                    '<input type="hidden" name="id" value="' + encodeURIComponent(post.id) + '" />' +
                                    '<input type="hidden" name="' + window.csrfParameter + '" value="' + window.csrfToken + '" />' +
                                    '<button type="submit" class="btn-close" aria-label="Close"></button>' +
                                    '</form>';
                            }

                            contenuto += '  </div>';

                            contenuto += '  <div class="toast-body">';
                            contenuto += '    <p><strong>Testo:</strong> ' + escapeHtml(post.testo || "") + '</p>';
                            contenuto += '    <p><strong>Email autore:</strong> ' + escapeHtml(post.email || "Email non disponibile") + '</p>';

                            if (post.pagamento !== null && post.pagamento !== undefined && post.pagamento !== "") {
                                contenuto += '<p><strong>Pagamento:</strong> € ' + escapeHtml(post.pagamento.toString()) + '</p>';
                            } else {
                                contenuto += '<p><strong>Pagamento:</strong> Da richiedere</p>';
                            }


                            contenuto += '<div style="display: flex; justify-content: space-between; align-items: center;">';

                            contenuto += '<a href="mailto:' + encodeURIComponent(post.email || '') + '?subject=Contatto dal sito&body=' + mailtoBody + '" target="_blank" style="text-decoration: none;">Contatta via email</a>';

                            if (post.emailAutore === window.emailUtenteLoggato) {
                                contenuto += '<a href="' + window.contextPath + '/modificapost?id=' + encodeURIComponent(post.id) + '" style="text-decoration:none;">Modifica</a>';
                            } else {

                                contenuto += '<div></div>';
                            }

                            contenuto += '</div>';

                            contenuto += '  </div>';
                            contenuto += '</div>';
                        }

                        resultsDiv.innerHTML = contenuto;


                    } else {
                        resultsDiv.innerHTML = '<h3 class="error">Errore nella ricerca.</h3>';
                        console.error('Errore nella richiesta AJAX:', xhr.statusText);
                    }
                }
            };

            xhr.send();
        });
    });

</script>


</body>
</html>
