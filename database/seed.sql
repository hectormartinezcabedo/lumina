-- ==========================================================================
-- seed.sql — Datos de prueba realistas para Lúmina
-- Ejecutar DESPUÉS de schema.sql
-- Las contraseñas son hashes de ejemplo (no corresponden a claves reales).
-- ==========================================================================

USE lumina;

-- --------------------------------------------------------------------------
-- USUARIOS (8 fotógrafos + 7 clientes = 15)
-- --------------------------------------------------------------------------
INSERT INTO usuario (id, nombre, email, password_hash, telefono, rol) VALUES
  (1,  'Marta García',     'marta.garcia@lumina.example',     '$2b$10$ejemploHashNoRealMartaGarcia000000000000000000000000', '611200301', 'fotografo'),
  (2,  'Sofía Martínez',   'sofia.martinez@lumina.example',   '$2b$10$ejemploHashNoRealSofiaMartinez0000000000000000000000', '611200302', 'fotografo'),
  (3,  'Carlos Ruiz',      'carlos.ruiz@lumina.example',      '$2b$10$ejemploHashNoRealCarlosRuiz00000000000000000000000000', '611200303', 'fotografo'),
  (4,  'Laura Pérez',      'laura.perez@lumina.example',      '$2b$10$ejemploHashNoRealLauraPerez00000000000000000000000000', '611200304', 'fotografo'),
  (5,  'Javier Moreno',    'javier.moreno@lumina.example',    '$2b$10$ejemploHashNoRealJavierMoreno000000000000000000000000', '611200305', 'fotografo'),
  (6,  'Elena Navarro',    'elena.navarro@lumina.example',    '$2b$10$ejemploHashNoRealElenaNavarro000000000000000000000000', '611200306', 'fotografo'),
  (7,  'Lucía Romero',     'lucia.romero@lumina.example',     '$2b$10$ejemploHashNoRealLuciaRomero0000000000000000000000000', '611200307', 'fotografo'),
  (8,  'Diego Fernández',  'diego.fernandez@lumina.example',  '$2b$10$ejemploHashNoRealDiegoFernandez0000000000000000000000', '611200308', 'fotografo'),
  (9,  'Ana López',        'ana.lopez@correo.example',        '$2b$10$ejemploHashNoRealAnaLopez0000000000000000000000000000', '622300401', 'cliente'),
  (10, 'Pablo Sánchez',    'pablo.sanchez@correo.example',    '$2b$10$ejemploHashNoRealPabloSanchez000000000000000000000000', '622300402', 'cliente'),
  (11, 'Irene Gómez',      'irene.gomez@correo.example',      '$2b$10$ejemploHashNoRealIreneGomez00000000000000000000000000', NULL,        'cliente'),
  (12, 'David Torres',     'david.torres@correo.example',     '$2b$10$ejemploHashNoRealDavidTorres0000000000000000000000000', '622300404', 'cliente'),
  (13, 'Nuria Castillo',   'nuria.castillo@correo.example',   '$2b$10$ejemploHashNoRealNuriaCastillo00000000000000000000000', '622300405', 'cliente'),
  (14, 'Raúl Ortega',      'raul.ortega@correo.example',      '$2b$10$ejemploHashNoRealRaulOrtega00000000000000000000000000', NULL,        'cliente'),
  (15, 'Clara Vidal',      'clara.vidal@correo.example',      '$2b$10$ejemploHashNoRealClaraVidal00000000000000000000000000', '622300407', 'cliente');

-- --------------------------------------------------------------------------
-- FOTÓGRAFOS (perfil profesional de los usuarios 1-8)
-- --------------------------------------------------------------------------
INSERT INTO fotografo (id, usuario_id, ciudad, bio, anios_exp) VALUES
  (1, 1, 'Madrid',    'Fotógrafa de bodas con estilo documental. Cuento vuestro día sin poses forzadas.', 12),
  (2, 2, 'Barcelona', 'Retrato con luz natural. Me encanta sacar la personalidad de cada persona.', 8),
  (3, 3, 'Valencia',  'Especialista en familias y niños. Sesiones relajadas, en casa o al aire libre.', 10),
  (4, 4, 'Madrid',    'Fotografía de moda y editorial para revistas y marcas.', 9),
  (5, 5, 'Sevilla',   'Bodas íntimas y elopements en Andalucía.', 7),
  (6, 6, 'Bilbao',    'Retrato corporativo para perfiles profesionales, webs y equipos.', 6),
  (7, 7, 'Málaga',    'Embarazo, recién nacido y primeros meses. Estudio climatizado y seguro para bebés.', 11),
  (8, 8, 'Barcelona', 'Lookbooks y producto para marcas emergentes y tiendas online.', 5);

-- --------------------------------------------------------------------------
-- CATEGORÍAS
-- --------------------------------------------------------------------------
INSERT INTO categoria (id, nombre, slug) VALUES
  (1, 'Bodas',     'bodas'),
  (2, 'Retratos',  'retratos'),
  (3, 'Familia',   'familia'),
  (4, 'Editorial', 'editorial'),
  (5, 'Producto',  'producto');

-- --------------------------------------------------------------------------
-- SERVICIOS (los 8 de mockData.js + 4 nuevos = 12)
-- --------------------------------------------------------------------------
INSERT INTO servicio (id, fotografo_id, categoria_id, titulo, descripcion, precio, duracion_horas, fotos_incluidas, entrega_horas, imagen, destacado) VALUES
  (1, 1, 1, 'Historias de amor, a tu manera',
     'Cobertura completa de vuestra boda, desde los preparativos hasta el primer baile, con un estilo natural y documental.',
     300.00, 8.0, 300, 720,
     'https://images.unsplash.com/photo-1519741497674-611481863552?q=80&w=800&auto=format&fit=crop', TRUE),
  (2, 2, 2, 'Retratos que hablan de ti',
     'Sumérgete en una experiencia fotográfica única. Capturamos tu esencia con iluminación natural y un enfoque íntimo.',
     150.00, 2.0, 15, 48,
     'https://images.unsplash.com/photo-1534528741775-53994a69daeb?q=80&w=800&auto=format&fit=crop', TRUE),
  (3, 3, 3, 'Momentos en familia',
     'Sesión familiar relajada en exteriores o en casa. Juegos, risas y fotos que querréis colgar en el salón.',
     120.00, 1.5, 25, 72,
     'https://images.unsplash.com/photo-1511895426328-dc8714191300?q=80&w=800&auto=format&fit=crop', FALSE),
  (4, 4, 4, 'Moda y editorial',
     'Producción editorial para revistas, portfolios de modelos y campañas. Incluye dirección de arte básica.',
     200.00, 4.0, 30, 96,
     'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?q=80&w=800&auto=format&fit=crop', TRUE),
  (5, 5, 1, 'Bodas íntimas al aire libre',
     'Para bodas pequeñas y elopements en el campo o la playa. Luz de atardecer y mucha emoción.',
     450.00, 5.0, 200, 480,
     'https://images.unsplash.com/photo-1606800052052-a08af7148866?q=80&w=800&auto=format&fit=crop', FALSE),
  (6, 6, 2, 'Retrato profesional y corporativo',
     'Fotos para LinkedIn, webs corporativas y equipos. Vengo a tu oficina con el estudio portátil.',
     90.00, 1.0, 5, 48,
     'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?q=80&w=800&auto=format&fit=crop', FALSE),
  (7, 7, 3, 'Sesión de embarazo y recién nacido',
     'Sesión tranquila en estudio, adaptada a los ritmos del bebé. Atrezo y vestuario incluidos.',
     180.00, 3.0, 20, 120,
     'https://images.unsplash.com/photo-1544126592-807ade215a0b?q=80&w=800&auto=format&fit=crop', TRUE),
  (8, 8, 4, 'Lookbook para marcas emergentes',
     'Lookbook de temporada para tu marca: localización, modelo y estilismo coordinados.',
     350.00, 6.0, 60, 168,
     'https://images.unsplash.com/photo-1483985988355-763728e1935b?q=80&w=800&auto=format&fit=crop', FALSE),
  (9, 5, 1, 'Preboda al atardecer',
     'Sesión de pareja antes de la boda para conoceros y perder la vergüenza delante de la cámara.',
     160.00, 2.0, 40, 96,
     'https://images.unsplash.com/photo-1606800052052-a08af7148866?q=80&w=800&auto=format&fit=crop', FALSE),
  (10, 4, 2, 'Retrato artístico en estudio',
     'Retrato en estudio con iluminación de autor. Ideal para actores, músicos y artistas.',
     220.00, 2.0, 12, 72,
     'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?q=80&w=800&auto=format&fit=crop', FALSE),
  (11, 3, 3, 'Mini sesión familiar de otoño',
     'Sesión corta de 30 minutos en el parque, perfecta para la felicitación de Navidad.',
     75.00, 0.5, 10, 72,
     'https://images.unsplash.com/photo-1511895426328-dc8714191300?q=80&w=800&auto=format&fit=crop', FALSE),
  (12, 8, 5, 'Fotografía de producto para e-commerce',
     'Fotos de producto con fondo blanco y fotos de ambiente, listas para tu tienda online.',
     140.00, 3.0, 25, 72,
     'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?q=80&w=800&auto=format&fit=crop', FALSE);

-- --------------------------------------------------------------------------
-- RESERVAS (12)
-- --------------------------------------------------------------------------
INSERT INTO reserva (usuario_id, servicio_id, fecha_sesion, estado, total, notas) VALUES
  (9,  2,  '2026-10-14 10:00:00', 'completada', 155.00, 'Retrato para web personal'),
  (10, 1,  '2026-09-20 12:00:00', 'completada', 305.00, 'Boda en finca a las afueras'),
  (11, 3,  '2026-11-08 17:00:00', 'completada', 125.00, NULL),
  (12, 6,  '2026-11-15 09:30:00', 'completada',  95.00, 'Equipo de 6 personas'),
  (13, 7,  '2026-12-12 11:00:00', 'confirmada', 185.00, 'Bebé de 10 días'),
  (14, 4,  '2026-12-18 16:00:00', 'pendiente',  205.00, NULL),
  (15, 5,  '2027-05-23 18:30:00', 'confirmada', 455.00, 'Boda en la playa'),
  (9,  11, '2026-11-22 16:00:00', 'completada',  80.00, 'Con perro'),
  (10, 9,  '2026-08-30 19:30:00', 'completada', 165.00, NULL),
  (11, 2,  '2026-10-02 10:00:00', 'completada', 155.00, NULL),
  (12, 12, '2026-12-20 10:00:00', 'cancelada',  145.00, 'Cambio de fechas'),
  (13, 8,  '2027-01-15 09:00:00', 'pendiente',  355.00, 'Colección primavera');

-- --------------------------------------------------------------------------
-- RESEÑAS (15)
-- --------------------------------------------------------------------------
INSERT INTO resena (usuario_id, servicio_id, puntuacion, comentario) VALUES
  (10, 1,  5, 'Marta captó cada detalle de nuestra boda. Repetiríamos sin dudarlo.'),
  (13, 1,  5, 'Profesional y muy cercana. Las fotos son preciosas.'),
  (9,  2,  5, 'Me sentí cómoda desde el primer minuto. Fotos muy naturales.'),
  (11, 2,  5, 'Sofía tiene un ojo increíble para la luz.'),
  (14, 2,  4, 'Muy buen resultado, la entrega tardó un día más de lo previsto.'),
  (11, 3,  5, 'Los niños se lo pasaron genial y las fotos son una maravilla.'),
  (15, 3,  4, 'Muy bonitas, aunque me habría gustado alguna foto más.'),
  (12, 4,  5, 'Resultado de revista, literalmente.'),
  (15, 5,  5, 'La luz del atardecer en las fotos es mágica.'),
  (12, 6,  4, 'Rápido y eficaz. Todo el equipo quedó contento con su foto.'),
  (9,  6,  5, 'Perfecto para mi perfil de LinkedIn.'),
  (13, 7,  5, 'Lucía tiene una paciencia infinita con los bebés.'),
  (14, 8,  5, 'El lookbook ha subido las ventas de la web.'),
  (10, 9,  5, 'Nos quitó toda la vergüenza antes de la boda.'),
  (9,  11, 4, 'Corta pero suficiente para la felicitación de Navidad.');

-- --------------------------------------------------------------------------
-- FAVORITOS (tabla M:N usuario <-> servicio)
-- --------------------------------------------------------------------------
INSERT INTO favorito (usuario_id, servicio_id) VALUES
  (9, 1), (9, 3), (9, 7),
  (10, 2), (10, 5),
  (11, 4), (11, 8),
  (12, 12),
  (13, 7), (13, 1),
  (14, 10),
  (15, 9);
