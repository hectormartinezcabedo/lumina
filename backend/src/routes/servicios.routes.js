/* ==========================================================================
   servicios.routes.js — Rutas de lectura de la API
   ========================================================================== */
const { Router } = require('express');
const {
  listarServicios,
  obtenerServicio,
  listarCategorias
} = require('../controllers/servicios.controller');

const router = Router();

router.get('/servicios', listarServicios);      // GET /api/servicios
router.get('/servicios/:id', obtenerServicio);  // GET /api/servicios/:id
router.get('/categorias', listarCategorias);    // GET /api/categorias

module.exports = router;
