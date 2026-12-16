/* ==========================================================================
   db.js — Pool de conexiones a MySQL (mysql2/promise)
   Las credenciales se leen de .env, nunca se escriben en el código.
   Un pool mantiene varias conexiones abiertas y las reutiliza entre
   peticiones, en lugar de abrir y cerrar una conexión por cada petición.
   ========================================================================== */
require('dotenv').config({ quiet: true });
const mysql = require('mysql2/promise');

const pool = mysql.createPool({
  host: process.env.DB_HOST || 'localhost',
  port: Number(process.env.DB_PORT) || 3306,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0,
  decimalNumbers: true // DECIMAL llega como número (150) y no como texto ("150.00")
});

module.exports = pool;
