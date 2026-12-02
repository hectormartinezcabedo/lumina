/* ==========================================================================
   ofertas.routes.js — Rutas de lectura de la API
   ========================================================================== */
const { Router } = require('express');
const {
  listarOfertas,
  obtenerOferta,
  listarPaquetes
} = require('../controllers/ofertas.controller');

const router = Router();

router.get('/ofertas', listarOfertas);      // GET /api/ofertas
router.get('/ofertas/:id', obtenerOferta);  // GET /api/ofertas/:id
router.get('/paquetes', listarPaquetes);    // GET /api/paquetes

module.exports = router;
