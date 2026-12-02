/* ==========================================================================
   ofertas.controller.js — Lógica de los endpoints de lectura (GET)
   Todas las consultas usan placeholders (?) para evitar inyección SQL.
   ========================================================================== */
const pool = require('../config/db');

// Datos que necesita una tarjeta de la web. Se juntan 5 tablas:
//   oferta ─ fotografo   (quién la ofrece)
//          ─ paquete     (tipo / categoría y duración)
//          ─ reserva ─ opinion   (para calcular la valoración media)
// Los alias coinciden con los nombres que usaba mockData.js, así el
// JavaScript del frontend apenas cambia.
const SELECT_OFERTA = `
  SELECT
    o.id_oferta                              AS id,
    o.titulo,
    f.nombre                                 AS fotografo,
    p.tipo                                   AS categoria,
    f.ciudad,
    o.precio_propio                          AS precio,
    ROUND(COALESCE(AVG(op.puntuacion), 0), 1) AS valoracion,
    COUNT(op.id_opinion)                     AS resenas,
    o.imagen,
    o.destacado
  FROM oferta o
    INNER JOIN fotografo f ON f.id_fotografo = o.id_fotografo
    INNER JOIN paquete   p ON p.id_paquete   = o.id_paquete
    LEFT  JOIN reserva   r ON r.id_oferta    = o.id_oferta
    LEFT  JOIN opinion  op ON op.id_reserva  = r.id_reserva
`;

// MySQL devuelve BOOLEAN como 0/1; lo convertimos a true/false
const formatear = (o) => ({ ...o, destacado: Boolean(o.destacado), valoracion: Number(o.valoracion) });

/* GET /api/ofertas  (opcional: ?categoria=bodas)
   Lista de ofertas con fotógrafo, tipo de paquete y valoración media. */
async function listarOfertas(req, res) {
  try {
    const { categoria } = req.query;
    const params = [];
    let where = '';
    if (categoria) {
      where = 'WHERE LOWER(p.tipo) = ?';
      params.push(String(categoria).toLowerCase());
    }

    const [rows] = await pool.query(
      `${SELECT_OFERTA} ${where}
       GROUP BY o.id_oferta
       ORDER BY o.destacado DESC, valoracion DESC, o.id_oferta`,
      params
    );
    res.status(200).json(rows.map(formatear));
  } catch (err) {
    console.error('Error en listarOfertas:', err.message);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
}

/* GET /api/ofertas/:id
   Una oferta con los datos del paquete, del fotógrafo y sus opiniones.
   400 si el id no es válido · 404 si no existe. */
async function obtenerOferta(req, res) {
  const id = Number(req.params.id);
  if (!Number.isInteger(id) || id <= 0) {
    return res.status(400).json({ error: 'El id debe ser un número entero positivo' });
  }

  try {
    const [rows] = await pool.query(
      `SELECT base.*,
              o.descripcion,
              p.descripcion  AS paquete,
              p.duracion     AS duracionHoras,
              p.precio_base  AS precioBase,
              f.especialidad,
              f.bio          AS fotografoBio,
              f.portfolio_url AS portfolioUrl
         FROM (${SELECT_OFERTA} WHERE o.id_oferta = ? GROUP BY o.id_oferta) AS base
         INNER JOIN oferta    o ON o.id_oferta    = base.id
         INNER JOIN paquete   p ON p.id_paquete   = o.id_paquete
         INNER JOIN fotografo f ON f.id_fotografo = o.id_fotografo`,
      [id]
    );

    if (rows.length === 0) {
      return res.status(404).json({ error: `No existe ninguna oferta con id ${id}` });
    }

    // Opiniones de esta oferta: opinion → reserva → usuario
    const [opiniones] = await pool.query(
      `SELECT op.id_opinion AS id, u.nombre AS autor, op.puntuacion, op.comentario, op.fecha
         FROM opinion op
         INNER JOIN reserva r ON r.id_reserva = op.id_reserva
         INNER JOIN usuario u ON u.id_usuario = r.id_usuario
        WHERE r.id_oferta = ?
        ORDER BY op.fecha DESC`,
      [id]
    );

    res.status(200).json({ ...formatear(rows[0]), listaResenas: opiniones });
  } catch (err) {
    console.error('Error en obtenerOferta:', err.message);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
}

/* GET /api/paquetes
   Paquetes (plantillas de servicio) con cuántas ofertas los usan. */
async function listarPaquetes(req, res) {
  try {
    const [rows] = await pool.query(
      `SELECT p.id_paquete AS id, p.tipo, p.descripcion, p.duracion, p.precio_base AS precioBase,
              COUNT(o.id_oferta) AS ofertas
         FROM paquete p
         LEFT JOIN oferta o ON o.id_paquete = p.id_paquete
        GROUP BY p.id_paquete
        ORDER BY p.tipo, p.precio_base`
    );
    res.status(200).json(rows);
  } catch (err) {
    console.error('Error en listarPaquetes:', err.message);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
}

module.exports = { listarOfertas, obtenerOferta, listarPaquetes };
