/* ==========================================================================
   server.js — Punto de entrada de la API REST de Lúmina
   Arranque:  npm start   (o  npm run dev  para reiniciar al guardar)
   ========================================================================== */
require('dotenv').config({ quiet: true });
const express = require('express');
const cors = require('cors');
const pool = require('./src/config/db');
const serviciosRoutes = require('./src/routes/servicios.routes');

const app = express();
const PORT = Number(process.env.PORT) || 3001;

// CORS: el frontend (Live Server, puerto 5500) y la API (puerto 3000) son
// orígenes distintos. Solo se autorizan los orígenes de CORS_ORIGIN.
const origenes = (process.env.CORS_ORIGIN || 'http://127.0.0.1:5500,http://localhost:5500')
  .split(',')
  .map((o) => o.trim());
app.use(cors({ origin: origenes, methods: ['GET'] }));

app.use(express.json());

// Comprobación rápida de que la API y la base de datos responden
app.get('/api/health', async (req, res) => {
  try {
    await pool.query('SELECT 1');
    res.status(200).json({ estado: 'ok', baseDeDatos: 'conectada' });
  } catch (err) {
    res.status(500).json({ estado: 'error', baseDeDatos: 'sin conexión' });
  }
});

app.use('/api', serviciosRoutes);

// Cualquier otra ruta: 404 en JSON
app.use((req, res) => {
  res.status(404).json({ error: `Ruta no encontrada: ${req.method} ${req.originalUrl}` });
});

app.listen(PORT, (err) => {
  if (err) {
    if (err.code === 'EADDRINUSE') {
      console.error(`El puerto ${PORT} ya está ocupado por otro programa. Cambia PORT en .env (y API_URL en js/api.js).`);
    } else {
      console.error('No se pudo arrancar el servidor:', err.message);
    }
    process.exit(1);
  }
  console.log(`API de Lúmina escuchando en http://localhost:${PORT}`);
});
