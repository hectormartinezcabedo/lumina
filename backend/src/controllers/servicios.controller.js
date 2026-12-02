/* ==========================================================================
   servicios.controller.js — Lógica de los endpoints de lectura (GET)
   Todas las consultas usan placeholders (?) para evitar inyección SQL.
   ========================================================================== */
const pool = require('../config/db');

// Campos comunes que necesita el frontend para pintar una tarjeta.
// Los nombres (alias) coinciden con los que usaba mockData.js, así el
// JavaScript del frontend apenas cambia.
const SELECT_SERVICIO = `
  SELECT
    s.id,
    s.titulo,
    u.nombre                              AS fotografo,
    c.nombre                              AS categoria,
    c.slug                                AS categoriaSlug,
    f.ciudad,
    s.precio,
    ROUND(COALESCE(AVG(r.puntuacion), 0), 1) AS valoracion,
    COUNT(r.id)                           AS resenas,
    s.imagen,
    s.destacado
  FROM servicio s
    INNER JOIN fotografo f ON f.id = s.fotografo_id
    INNER JOIN usuario   u ON u.id = f.usuario_id
    INNER JOIN categoria c ON c.id = s.categoria_id
    LEFT  JOIN resena    r ON r.servicio_id = s.id
`;

// MySQL devuelve BOOLEAN como 0/1 y AVG como número; los dejamos con el tipo correcto
const formatear = (s) => ({ ...s, destacado: Boolean(s.destacado), valoracion: Number(s.valoracion) });

/* GET /api/servicios  (opcional: ?categoria=bodas)
   Devuelve todos los servicios con su fotógrafo, categoría y valoración media. */
async function listarServicios(req, res) {
  try {
    const { categoria } = req.query;
    const params = [];
    let where = '';
    if (categoria) {
      where = 'WHERE c.slug = ?';
      params.push(String(categoria).toLowerCase());
    }

    const [rows] = await pool.query(
      `${SELECT_SERVICIO} ${where} GROUP BY s.id ORDER BY s.destacado DESC, valoracion DESC`,
      params
    );
    res.status(200).json(rows.map(formatear));
  } catch (err) {
    console.error('Error en listarServicios:', err.message);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
}

/* GET /api/servicios/:id
   Devuelve un servicio con todos sus datos y sus reseñas. 404 si no existe. */
async function obtenerServicio(req, res) {
  const id = Number(req.params.id);
  if (!Number.isInteger(id) || id <= 0) {
    return res.status(400).json({ error: 'El id debe ser un número entero positivo' });
  }

  try {
    const [rows] = await pool.query(
      `SELECT base.*, s.descripcion, s.duracion_horas AS duracionHoras,
              s.fotos_incluidas AS fotosIncluidas, s.entrega_horas AS entregaHoras,
              f.bio AS fotografoBio, f.anios_exp AS fotografoExperiencia
         FROM (${SELECT_SERVICIO} WHERE s.id = ? GROUP BY s.id) AS base
         INNER JOIN servicio  s ON s.id = base.id
         INNER JOIN fotografo f ON f.id = s.fotografo_id`,
      [id]
    );

    if (rows.length === 0) {
      return res.status(404).json({ error: `No existe ningún servicio con id ${id}` });
    }

    const [resenas] = await pool.query(
      `SELECT r.id, u.nombre AS autor, r.puntuacion, r.comentario, r.creado_en AS fecha
         FROM resena r
         INNER JOIN usuario u ON u.id = r.usuario_id
        WHERE r.servicio_id = ?
        ORDER BY r.creado_en DESC`,
      [id]
    );

    res.status(200).json({ ...formatear(rows[0]), listaResenas: resenas });
  } catch (err) {
    console.error('Error en obtenerServicio:', err.message);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
}

/* GET /api/categorias
   Devuelve las categorías con el número de servicios de cada una. */
async function listarCategorias(req, res) {
  try {
    const [rows] = await pool.query(
      `SELECT c.id, c.nombre, c.slug, COUNT(s.id) AS servicios
         FROM categoria c
         LEFT JOIN servicio s ON s.categoria_id = c.id
        GROUP BY c.id
        ORDER BY c.nombre`
    );
    res.status(200).json(rows);
  } catch (err) {
    console.error('Error en listarCategorias:', err.message);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
}

module.exports = { listarServicios, obtenerServicio, listarCategorias };
