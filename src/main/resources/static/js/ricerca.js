
// funzione suggerimenti generica della barra di ricerca;
function ricerca(str, tipo) {
    // id dinamico del datalist in base al tipo (post o utenti)
    var datalistId = tipo === 'utenti' ? 'datalist-utenti' : 'ricerca-datalist';
    var datalist = document.getElementById(datalistId);

    if (str.length === 0) {
        datalist.innerHTML = ''; // svuota i suggerimenti
        return;
    }

    var xmlHttpReq = new XMLHttpRequest();
    xmlHttpReq.responseType = "json";

    xmlHttpReq.onreadystatechange = function () {
        if (this.readyState === 4 && this.status === 200) {
            datalist.innerHTML = ''; // pulisci datalist
            for (var i in this.response) {
                var option = document.createElement('option');
                option.value = this.response[i]; // valore suggerito
                datalist.appendChild(option);
            }
        }
    };


    xmlHttpReq.open("GET", "/cineproject/cerca?q=" + encodeURIComponent(str) + "&tipo=" + tipo, true);
    xmlHttpReq.send();
}
