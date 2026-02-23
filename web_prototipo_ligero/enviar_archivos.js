// Botón para enviar archivos recientes por email
// Requiere integración backend

function enviarArchivosRecientes() {
  fetch('http://127.0.0.1:5000/enviar_ultimos', { method: 'POST' })
    .then(response => response.text())
    .then(data => alert('Archivos enviados: ' + data))
    .catch(error => alert('Error: ' + error));
}

// En tu HTML:
// <button onclick="enviarArchivosRecientes()">Enviar archivos</button>
si