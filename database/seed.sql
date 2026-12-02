-- ==========================================================================
-- seed.sql — Datos de prueba realistas para Lúmina
-- Ejecutar DESPUÉS de schema.sql
-- Las contraseñas son hashes de ejemplo (no corresponden a claves reales).
-- ==========================================================================

USE lumina;

-- --------------------------------------------------------------------------
-- USUARIOS (clientes) · 10
-- --------------------------------------------------------------------------
INSERT INTO usuario (id_usuario, nombre, email, password, telefono) VALUES
  (1,  'Sofía García',    'sofia.garcia@correo.example',    '$2b$10$ejemploHashNoRealSofiaGarcia0000000000000000000000000', '622300401'),
  (2,  'Pablo Sánchez',   'pablo.sanchez@correo.example',   '$2b$10$ejemploHashNoRealPabloSanchez000000000000000000000000', '622300402'),
  (3,  'Irene Gómez',     'irene.gomez@correo.example',     '$2b$10$ejemploHashNoRealIreneGomez00000000000000000000000000', NULL),
  (4,  'David Torres',    'david.torres@correo.example',    '$2b$10$ejemploHashNoRealDavidTorres0000000000000000000000000', '622300404'),
  (5,  'Nuria Castillo',  'nuria.castillo@correo.example',  '$2b$10$ejemploHashNoRealNuriaCastillo00000000000000000000000', '622300405'),
  (6,  'Raúl Ortega',     'raul.ortega@correo.example',     '$2b$10$ejemploHashNoRealRaulOrtega00000000000000000000000000', NULL),
  (7,  'Clara Vidal',     'clara.vidal@correo.example',     '$2b$10$ejemploHashNoRealClaraVidal00000000000000000000000000', '622300407'),
  (8,  'Ana López',       'ana.lopez@correo.example',       '$2b$10$ejemploHashNoRealAnaLopez0000000000000000000000000000', '622300408'),
  (9,  'Marcos Gil',      'marcos.gil@correo.example',      '$2b$10$ejemploHashNoRealMarcosGil000000000000000000000000000', '622300409'),
  (10, 'Lucía Herrera',   'lucia.herrera@correo.example',   '$2b$10$ejemploHashNoRealLuciaHerrera00000000000000000000000', NULL);

-- --------------------------------------------------------------------------
-- FOTÓGRAFOS · 8
-- --------------------------------------------------------------------------
INSERT INTO fotografo (id_fotografo, nombre, especialidad, bio, portfolio_url, ciudad) VALUES
  (1, 'Marta García',    'Bodas',            'Fotógrafa de bodas con estilo documental. Cuento vuestro día sin poses forzadas.',      'https://portfolio.example/marta-garcia',    'Madrid'),
  (2, 'Sofía Martínez',  'Retrato',          'Retrato con luz natural. Me encanta sacar la personalidad de cada persona.',            'https://portfolio.example/sofia-martinez',  'Barcelona'),
  (3, 'Carlos Ruiz',     'Familia',          'Especialista en familias y niños. Sesiones relajadas, en casa o al aire libre.',        'https://portfolio.example/carlos-ruiz',     'Valencia'),
  (4, 'Laura Pérez',     'Moda y editorial', 'Fotografía de moda y editorial para revistas y marcas.',                                'https://portfolio.example/laura-perez',     'Madrid'),
  (5, 'Javier Moreno',   'Bodas',            'Bodas íntimas y elopements en Andalucía.',                                              'https://portfolio.example/javier-moreno',   'Sevilla'),
  (6, 'Elena Navarro',   'Corporativo',      'Retrato corporativo para perfiles profesionales, webs y equipos.',                      'https://portfolio.example/elena-navarro',   'Bilbao'),
  (7, 'Lucía Romero',    'Newborn',          'Embarazo, recién nacido y primeros meses. Estudio climatizado y seguro para bebés.',    'https://portfolio.example/lucia-romero',    'Málaga'),
  (8, 'Diego Fernández', 'Moda y producto',  'Lookbooks y producto para marcas emergentes y tiendas online.',                         'https://portfolio.example/diego-fernandez', 'Barcelona');

-- --------------------------------------------------------------------------
-- PAQUETES (plantillas de servicio) · 11
-- --------------------------------------------------------------------------
INSERT INTO paquete (id_paquete, tipo, descripcion, duracion, precio_base) VALUES
  (1,  'Bodas',     'Cobertura completa del día de la boda',  8.0, 350.00),
  (2,  'Bodas',     'Boda íntima o elopement',                5.0, 400.00),
  (3,  'Bodas',     'Sesión de preboda',                      2.0, 150.00),
  (4,  'Retratos',  'Sesión de retrato',                      2.0, 140.00),
  (5,  'Retratos',  'Retrato corporativo',                    1.0, 100.00),
  (6,  'Familia',   'Sesión familiar',                        1.5, 120.00),
  (7,  'Familia',   'Embarazo y recién nacido',               3.0, 190.00),
  (8,  'Familia',   'Mini sesión de temporada',               0.5,  70.00),
  (9,  'Editorial', 'Producción editorial y de moda',         4.0, 220.00),
  (10, 'Editorial', 'Lookbook de marca',                      6.0, 320.00),
  (11, 'Producto',  'Fotografía de producto',                 3.0, 130.00);

-- --------------------------------------------------------------------------
-- OFERTAS (servicios publicados) · 12
-- Las 8 primeras son las que había en mockData.js
-- --------------------------------------------------------------------------
INSERT INTO oferta (id_oferta, id_fotografo, id_paquete, precio_propio, titulo, descripcion, imagen, destacado) VALUES
  (1, 1, 1, 300.00, 'Historias de amor, a tu manera',
     'Cobertura completa de vuestra boda, desde los preparativos hasta el primer baile, con un estilo natural y documental.',
     'https://images.unsplash.com/photo-1519741497674-611481863552?q=80&w=800&auto=format&fit=crop', TRUE),
  (2, 2, 4, 150.00, 'Retratos que hablan de ti',
     'Sumérgete en una experiencia fotográfica única. Capturamos tu esencia con iluminación natural y un enfoque íntimo.',
     'https://images.unsplash.com/photo-1534528741775-53994a69daeb?q=80&w=800&auto=format&fit=crop', TRUE),
  (3, 3, 6, 120.00, 'Momentos en familia',
     'Sesión familiar relajada en exteriores o en casa. Juegos, risas y fotos que querréis colgar en el salón.',
     'https://images.unsplash.com/photo-1511895426328-dc8714191300?q=80&w=800&auto=format&fit=crop', FALSE),
  (4, 4, 9, 200.00, 'Moda y editorial',
     'Producción editorial para revistas, portfolios de modelos y campañas. Incluye dirección de arte básica.',
     'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?q=80&w=800&auto=format&fit=crop', TRUE),
  (5, 5, 2, 450.00, 'Bodas íntimas al aire libre',
     'Para bodas pequeñas y elopements en el campo o la playa. Luz de atardecer y mucha emoción.',
     'https://images.unsplash.com/photo-1606800052052-a08af7148866?q=80&w=800&auto=format&fit=crop', FALSE),
  (6, 6, 5,  90.00, 'Retrato profesional y corporativo',
     'Fotos para LinkedIn, webs corporativas y equipos. Vengo a tu oficina con el estudio portátil.',
     'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?q=80&w=800&auto=format&fit=crop', FALSE),
  (7, 7, 7, 180.00, 'Sesión de embarazo y recién nacido',
     'Sesión tranquila en estudio, adaptada a los ritmos del bebé. Atrezo y vestuario incluidos.',
     'https://images.unsplash.com/photo-1544126592-807ade215a0b?q=80&w=800&auto=format&fit=crop', TRUE),
  (8, 8, 10, 350.00, 'Lookbook para marcas emergentes',
     'Lookbook de temporada para tu marca: localización, modelo y estilismo coordinados.',
     'https://images.unsplash.com/photo-1483985988355-763728e1935b?q=80&w=800&auto=format&fit=crop', FALSE),
  (9, 5, 3, 160.00, 'Preboda al atardecer',
     'Sesión de pareja antes de la boda para conoceros y perder la vergüenza delante de la cámara.',
     'https://images.unsplash.com/photo-1606800052052-a08af7148866?q=80&w=800&auto=format&fit=crop', FALSE),
  (10, 4, 4, 220.00, 'Retrato artístico en estudio',
     'Retrato en estudio con iluminación de autor. Ideal para actores, músicos y artistas.',
     'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?q=80&w=800&auto=format&fit=crop', FALSE),
  (11, 3, 8,  75.00, 'Mini sesión familiar de otoño',
     'Sesión corta de 30 minutos en el parque, perfecta para la felicitación de Navidad.',
     'https://images.unsplash.com/photo-1511895426328-dc8714191300?q=80&w=800&auto=format&fit=crop', FALSE),
  (12, 8, 11, 140.00, 'Fotografía de producto para e-commerce',
     'Fotos de producto con fondo blanco y fotos de ambiente, listas para tu tienda online.',
     'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?q=80&w=800&auto=format&fit=crop', FALSE);

-- --------------------------------------------------------------------------
-- RESERVAS · 20
-- Las 15 primeras son sesiones ya realizadas (tienen opinión)
-- --------------------------------------------------------------------------
INSERT INTO reserva (id_reserva, id_usuario, id_oferta, fecha_sesion, estado) VALUES
  (1,  2,  1,  '2026-09-20 12:00:00', 'Confirmada'),
  (2,  5,  1,  '2026-06-13 11:00:00', 'Confirmada'),
  (3,  1,  2,  '2026-10-14 10:00:00', 'Confirmada'),
  (4,  3,  2,  '2026-10-02 10:00:00', 'Confirmada'),
  (5,  6,  2,  '2026-11-05 17:00:00', 'Confirmada'),
  (6,  3,  3,  '2026-11-08 17:00:00', 'Confirmada'),
  (7,  7,  3,  '2026-10-25 11:00:00', 'Confirmada'),
  (8,  4,  4,  '2026-09-12 16:00:00', 'Confirmada'),
  (9,  7,  5,  '2026-07-18 19:30:00', 'Confirmada'),
  (10, 4,  6,  '2026-11-15 09:30:00', 'Confirmada'),
  (11, 1,  6,  '2026-10-20 13:00:00', 'Confirmada'),
  (12, 5,  7,  '2026-11-20 11:00:00', 'Confirmada'),
  (13, 6,  8,  '2026-08-03 09:00:00', 'Confirmada'),
  (14, 2,  9,  '2026-08-30 19:30:00', 'Confirmada'),
  (15, 1,  11, '2026-11-22 16:00:00', 'Confirmada'),
  (16, 8,  7,  '2026-12-12 11:00:00', 'Confirmada'),
  (17, 6,  4,  '2026-12-18 16:00:00', 'Pendiente'),
  (18, 9,  5,  '2027-05-23 18:30:00', 'Pendiente'),
  (19, 4,  12, '2026-12-20 10:00:00', 'Cancelada'),
  (20, 10, 10, '2027-01-15 09:00:00', 'Pendiente');

-- --------------------------------------------------------------------------
-- OPINIONES · 15 (una por cada reserva ya realizada, relación 1:1)
-- --------------------------------------------------------------------------
INSERT INTO opinion (id_reserva, puntuacion, comentario, fecha) VALUES
  (1,  5, 'Marta captó cada detalle de nuestra boda. Repetiríamos sin dudarlo.',     '2026-10-15 20:10:00'),
  (2,  5, 'Profesional y muy cercana. Las fotos son preciosas.',                     '2026-07-10 18:30:00'),
  (3,  5, 'Me sentí cómoda desde el primer minuto. Fotos muy naturales.',            '2026-10-18 12:00:00'),
  (4,  5, 'Sofía tiene un ojo increíble para la luz.',                               '2026-10-06 09:45:00'),
  (5,  4, 'Muy buen resultado, la entrega tardó un día más de lo previsto.',         '2026-11-10 21:00:00'),
  (6,  5, 'Los niños se lo pasaron genial y las fotos son una maravilla.',           '2026-11-12 19:20:00'),
  (7,  4, 'Muy bonitas, aunque me habría gustado alguna foto más.',                  '2026-10-29 10:15:00'),
  (8,  5, 'Resultado de revista, literalmente.',                                     '2026-09-18 17:00:00'),
  (9,  5, 'La luz del atardecer en las fotos es mágica.',                            '2026-08-05 22:40:00'),
  (10, 4, 'Rápido y eficaz. Todo el equipo quedó contento con su foto.',             '2026-11-18 08:50:00'),
  (11, 5, 'Perfecto para mi perfil de LinkedIn.',                                    '2026-10-23 14:30:00'),
  (12, 5, 'Lucía tiene una paciencia infinita con los bebés.',                       '2026-11-27 16:05:00'),
  (13, 5, 'El lookbook ha subido las ventas de la web.',                             '2026-08-20 11:00:00'),
  (14, 5, 'Nos quitó toda la vergüenza antes de la boda.',                           '2026-09-04 20:00:00'),
  (15, 4, 'Corta pero suficiente para la felicitación de Navidad.',                  '2026-11-26 18:15:00');
