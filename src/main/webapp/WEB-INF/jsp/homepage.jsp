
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
        <c:if test="${not empty message}">
            <div class="alert alert-success">
                ${message}
            </div>
        </c:if>
</div>




<!-- Se l'utente è loggato visualizza la sua homepage -->
<sec:authorize access="isAuthenticated()">
    <p>Ciao, <sec:authentication property="name" />!</p>



<!-- Bacheca post -->
    <h4>Post</h4>
    <div class="togglecerca">
        <form id="filtroForm" action="/ricerca-filtrata">
            <input type="text" name="q" list="ricerca-datalist" placeholder="Esplora" value="${param.q}" onkeyup="ricerca(this.value, 'post')" />
            <datalist id="ricerca-datalist"></datalist>

            <input type="number" name="pagamentoMin" placeholder="Pagamento min" value="${param.pagamentoMin}" min="0" step="0.01" />
            <input type="number" name="pagamentoMax" placeholder="Pagamento max" value="${param.pagamentoMax}" min="0" step="0.01" />

            <select name="ordineData">
                <option value="" ${param.ordineData == null || param.ordineData == '' ? 'selected' : ''}>Ordina per data</option>
                <option value="desc" ${param.ordineData == 'desc' ? 'selected' : ''}>Dal più recente</option>
                <option value="asc" ${param.ordineData == 'asc' ? 'selected' : ''}>Dal più vecchio</option>
            </select>

            <select name="ordinePagamento">
                <option value="" ${param.ordinePagamento == null || param.ordinePagamento == '' ? 'selected' : ''}>Ordina per pagamento</option>
                <option value="asc" ${param.ordinePagamento == 'asc' ? 'selected' : ''}>dal più economico</option>
                <option value="desc" ${param.ordinePagamento == 'desc' ? 'selected' : ''}>dal più costoso</option>
            </select>

            <button type="submit" >Cerca</button>
        </form>


    </div>

<div id="results">

    <c:choose>
        <c:when test="${empty listaPost}">
            <h3 class="empty">Nessun risultato.</h3>
        </c:when>
        <c:otherwise>


        <c:forEach var="post" items="${listaPost}">
            <div style="border: 1px solid #ccc; padding: 10px; margin: 10px 0;">
                <h3>${post.titolo}</h3>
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
                <p><strong>Data di creazione:</strong> ${post.datadicreazione}</p>

                <p><a href="mailto:${post.email}?subject=Contatto%20dal%20sito&body=Ciao,%20sono%20interessato%20al%20tuo%20post%20intitolato%20'${post.titolo}'." target="_blank">
                    Contatta via email
                </a></p>
                <!-- Se il post appartiene all'utente loggato, può modificare o eliminare -->
                <c:if test="${post.emailAutore == emailUtenteLoggato}">
                    <a href="${pageContext.request.contextPath}/modificapost?id=${post.id}">Modifica</a>
                    <form action="${pageContext.request.contextPath}/eliminapost" method="post" style="display:inline;">
                        <input type="hidden" name="id" value="${post.id}" />
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                        <button type="submit" onclick="return confirm('Sei sicuro di voler eliminare questo post?');">Elimina</button>
                    </form>
                </c:if>

                <!-- Se è admin, può solo eliminare -->
                <sec:authorize access="hasRole('ROLE_ADMIN')">

                        <form action="${pageContext.request.contextPath}/eliminapost" method="post" style="display:inline;">
                            <input type="hidden" name="id" value="${post.id}" />
                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                            <button type="submit" onclick="return confirm('Sei sicuro di voler eliminare questo post?');">Elimina</button>
                        </form>

                </sec:authorize>


            </div>
        </c:forEach>
     </c:otherwise>
    </c:choose>
</div>

</sec:authorize>
<script>
    window.emailUtenteLoggato = "${emailUtenteLoggato}";      // Email utente loggato, da confrontare con post.emailAutore
    window.csrfParameter = "${_csrf.parameterName}";          // Nome parametro CSRF
    window.csrfToken = "${_csrf.token}";                       // Token CSRF per form di eliminazione
    window.contextPath = "${pageContext.request.contextPath}"; // Path contestuale app
    window.isAdmin = ${pageContext.request.isUserInRole('ROLE_ADMIN')};

</script>

<script>
<!-- script per la ricerca filtrata -->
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


                        console.log(posts)
                        for (var i = 0; i < posts.length; i++) {
                            var post = posts[i];

                            console.log("Email autore: '${post.emailAutore}'");
                            contenuto += '<div style="border: 1px solid #ccc; padding: 10px; margin: 10px 0;">';
                            contenuto += '<h3>' + escapeHtml(post.titolo || "Titolo non disponibile") + '</h3>';
                            contenuto += '<p><strong>Testo:</strong> ' + escapeHtml(post.testo || "") + '</p>';
                            contenuto += '<p><strong>Email autore:</strong> ' + escapeHtml(post.email || "Email non disponibile") + '</p>';

                            if (post.pagamento !== null && post.pagamento !== undefined && post.pagamento !== "") {
                                contenuto += '<p><strong>Pagamento:</strong> € ' + escapeHtml(post.pagamento.toString()) + '</p>';
                            } else {
                                contenuto += '<p><strong>Pagamento:</strong> Da richiedere</p>';
                            }

                            var dataFormattata = post.datadicreazione ? new Date(post.datadicreazione).toLocaleDateString("it-IT") : "Data non disponibile";
                            contenuto += '<p><strong>Data di creazione:</strong> ' + escapeHtml(dataFormattata) + '</p>';

                            // mailto link, con escape del titolo per sicurezza
                            var mailtoBody = encodeURIComponent("Ciao, sono interessato al tuo post intitolato '" + (post.titolo || "") + "'.");
                            contenuto += '<p><a href="mailto:' + encodeURIComponent(post.email || '') + '?subject=Contatto dal sito&body=' + mailtoBody + '" target="_blank">Contatta via email</a></p>';

                          // Utente loggato = autore
                            if (post.emailAutore === window.emailUtenteLoggato) {
                                contenuto += '<a href="' + window.contextPath + '/modificapost?id=' + encodeURIComponent(post.id) + '">Modifica</a> ';

                                contenuto += '<form action="' + window.contextPath + '/eliminapost" method="post" style="display:inline;">' +
                                    '<input type="hidden" name="id" value="' + encodeURIComponent(post.id) + '" />' +
                                    '<input type="hidden" name="' + window.csrfParameter + '" value="' + window.csrfToken + '" />' +
                                    '<button type="submit" onclick="return confirm(\'Sei sicuro di voler eliminare questo post?\');">Elimina</button>' +
                                    '</form>';
                            }

                            // Admin può eliminare SOLO se non è l'autore
                            if (window.isAdmin === true) {
                                contenuto += '<form action="' + window.contextPath + '/eliminapost" method="post" style="display:inline;">' +
                                    '<input type="hidden" name="id" value="' + encodeURIComponent(post.id) + '" />' +
                                    '<input type="hidden" name="' + window.csrfParameter + '" value="' + window.csrfToken + '" />' +
                                    '<button type="submit" onclick="return confirm(\'Sei sicuro di voler eliminare questo post?\');">Elimina</button>' +
                                    '</form>';
                            }


                            contenuto += '</div>';
                        }

                        // creo la lista di posts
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
