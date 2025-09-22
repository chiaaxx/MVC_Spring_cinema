
const form = document.getElementById('filtroForm');
form.addEventListener('submit', function(event) {
    event.preventDefault();
    filtro(event);
});

function filtro(str)  {

    const form = document.getElementById('filtroForm');
    const resultsDiv = document.getElementById('results');


        const formData = new FormData(form);
        const params = new URLSearchParams(formData).toString();

        const xhr = new XMLHttpRequest();
        xhr.responseType = 'json';

        xhr.onreadystatechange = function () {
            if (xhr.readyState === 4) {
                if (xhr.status === 200) {
                    const posts = xhr.response;
                    resultsDiv.innerHTML = '';

                    if (!posts || posts.length === 0) {
                        resultsDiv.innerHTML = '<p>Nessun risultato trovato.</p>';
                        return;
                    }

                    posts.forEach(post => {
                        const postElem = document.createElement('div');
                        postElem.innerHTML = `
                            <h3>${post.titolo}</h3>
                            <p>${post.testo}</p>
                            <p>Pagamento: ${post.pagamento}</p>
                            <p>Data: ${new Date(post.datadicreazione).toLocaleDateString()}</p>
                        `;
                        resultsDiv.appendChild(postElem);
                    });
                } else {
                    resultsDiv.innerHTML = `<p>Errore: ${xhr.status}</p>`;
                }
            }
        };


        xhr.open('GET', `${form.action}?${params}`, true);
        xhr.send();
}

