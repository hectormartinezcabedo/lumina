/* ==========================================================================
   api.js — Cliente de la API REST (sustituye a mockData.js)
   Todas las páginas piden los datos al backend Express con fetch().
   ========================================================================== */

const API_URL = "http://localhost:3001/api";

/* Pide una ruta a la API y devuelve el JSON.
   Si la respuesta no es 2xx lanza un error con el código HTTP (404, 500...). */
async function apiGet(ruta) {
  const res = await fetch(`${API_URL}${ruta}`);
  const datos = await res.json().catch(() => ({}));
  if (!res.ok) {
    const err = new Error(datos.error || `Error ${res.status}`);
    err.status = res.status;
    throw err;
  }
  return datos;
}
