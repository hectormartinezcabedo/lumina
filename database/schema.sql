-- ==========================================================================
-- schema.sql — Lúmina · Diseño físico (DDL)
-- Traducción a MySQL del diagrama entidad-relación y del modelo relacional
-- del Proyecto 1 (Hito 1): USUARIO, FOTOGRAFO, PAQUETE, OFERTA, RESERVA y OPINION.
--
-- Relaciones (según el Proyecto 1):
--   FOTOGRAFO 1:N OFERTA   · un fotógrafo crea muchas ofertas
--   PAQUETE   1:N OFERTA   · un paquete se usa en muchas ofertas
--   USUARIO   1:N RESERVA  · un usuario realiza muchas reservas
--   OFERTA    1:N RESERVA  · una oferta genera muchas reservas
--   RESERVA   1:1 OPINION  · cada reserva genera como máximo una opinión
--
-- RESERVA hace de tabla intermedia de la relación M:N entre USUARIO y OFERTA
-- (un usuario reserva muchas ofertas y una oferta la reservan muchos usuarios).
--
-- Columnas añadidas respecto al Proyecto 1 (las necesita la interfaz del
-- Proyecto 2): oferta.titulo, oferta.descripcion, oferta.imagen,
-- oferta.destacado y fotografo.ciudad.
-- ==========================================================================

DROP DATABASE IF EXISTS lumina;
CREATE DATABASE lumina
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE lumina;

-- --------------------------------------------------------------------------
-- USUARIO: el cliente. Busca servicios, reserva y opina.
-- --------------------------------------------------------------------------
CREATE TABLE usuario (
  id_usuario  INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  nombre      VARCHAR(80)   NOT NULL,
  email       VARCHAR(120)  NOT NULL,
  password    VARCHAR(255)  NOT NULL,          -- se guarda el hash, nunca la contraseña en claro
  telefono    VARCHAR(20)   NULL,
  creado_en   TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id_usuario),
  CONSTRAINT uq_usuario_email UNIQUE (email)
) ENGINE=InnoDB;

-- --------------------------------------------------------------------------
-- FOTOGRAFO: el profesional que publica ofertas.
-- --------------------------------------------------------------------------
CREATE TABLE fotografo (
  id_fotografo   INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  nombre         VARCHAR(80)   NOT NULL,
  especialidad   VARCHAR(60)   NOT NULL,
  bio            TEXT          NULL,
  portfolio_url  VARCHAR(255)  NULL,
  ciudad         VARCHAR(60)   NOT NULL,
  PRIMARY KEY (id_fotografo),
  CONSTRAINT uq_fotografo_portfolio UNIQUE (portfolio_url)
) ENGINE=InnoDB;

-- --------------------------------------------------------------------------
-- PAQUETE: plantilla de servicio (Bodas, Retratos, Familia...) con precio base.
-- --------------------------------------------------------------------------
CREATE TABLE paquete (
  id_paquete   INT UNSIGNED   NOT NULL AUTO_INCREMENT,
  tipo         VARCHAR(40)    NOT NULL,         -- categoría: Bodas, Retratos, Familia...
  descripcion  VARCHAR(255)   NOT NULL,
  duracion     DECIMAL(3,1)   NOT NULL,         -- en horas (0.5 = 30 minutos)
  precio_base  DECIMAL(8,2)   NOT NULL,
  PRIMARY KEY (id_paquete),
  CONSTRAINT uq_paquete_tipo_desc UNIQUE (tipo, descripcion),
  CONSTRAINT chk_paquete_duracion CHECK (duracion > 0),
  CONSTRAINT chk_paquete_precio   CHECK (precio_base >= 0)
) ENGINE=InnoDB;

-- --------------------------------------------------------------------------
-- OFERTA: el servicio publicado. Une un fotógrafo con un paquete y fija su
-- propio precio. Es lo que se pinta en las tarjetas de la web.
-- --------------------------------------------------------------------------
CREATE TABLE oferta (
  id_oferta      INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  id_fotografo   INT UNSIGNED  NOT NULL,
  id_paquete     INT UNSIGNED  NOT NULL,
  precio_propio  DECIMAL(8,2)  NOT NULL,
  titulo         VARCHAR(120)  NOT NULL,
  descripcion    TEXT          NOT NULL,
  imagen         VARCHAR(255)  NOT NULL,
  destacado      BOOLEAN       NOT NULL DEFAULT FALSE,
  PRIMARY KEY (id_oferta),
  CONSTRAINT chk_oferta_precio CHECK (precio_propio >= 0),
  -- Si se borra un fotógrafo, se borran sus ofertas
  CONSTRAINT fk_oferta_fotografo FOREIGN KEY (id_fotografo)
    REFERENCES fotografo (id_fotografo) ON DELETE CASCADE ON UPDATE CASCADE,
  -- No se puede borrar un paquete que todavía usan ofertas
  CONSTRAINT fk_oferta_paquete FOREIGN KEY (id_paquete)
    REFERENCES paquete (id_paquete) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- --------------------------------------------------------------------------
-- RESERVA: núcleo transaccional. Un usuario contrata una oferta para una fecha.
-- --------------------------------------------------------------------------
CREATE TABLE reserva (
  id_reserva    INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  id_usuario    INT UNSIGNED  NOT NULL,
  id_oferta     INT UNSIGNED  NOT NULL,
  fecha_sesion  DATETIME      NOT NULL,
  estado        ENUM('Pendiente', 'Confirmada', 'Cancelada') NOT NULL DEFAULT 'Pendiente',
  PRIMARY KEY (id_reserva),
  -- Un usuario no puede reservar la misma oferta dos veces a la misma hora
  CONSTRAINT uq_reserva_usuario_oferta_fecha UNIQUE (id_usuario, id_oferta, fecha_sesion),
  -- Las reservas son registros económicos: no se pueden quedar huérfanas,
  -- así que no se deja borrar un usuario o una oferta que tenga reservas
  CONSTRAINT fk_reserva_usuario FOREIGN KEY (id_usuario)
    REFERENCES usuario (id_usuario) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_reserva_oferta FOREIGN KEY (id_oferta)
    REFERENCES oferta (id_oferta) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- --------------------------------------------------------------------------
-- OPINION: la reseña. Relación 1:1 con RESERVA (UNIQUE en id_reserva), así
-- solo opina quien ha contratado el servicio, y una sola vez.
-- --------------------------------------------------------------------------
CREATE TABLE opinion (
  id_opinion   INT UNSIGNED     NOT NULL AUTO_INCREMENT,
  id_reserva   INT UNSIGNED     NOT NULL,
  puntuacion   TINYINT UNSIGNED NOT NULL,
  comentario   TEXT             NULL,
  fecha        TIMESTAMP        NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id_opinion),
  CONSTRAINT uq_opinion_reserva UNIQUE (id_reserva),
  CONSTRAINT chk_opinion_puntuacion CHECK (puntuacion BETWEEN 1 AND 5),
  -- La opinión no tiene sentido sin su reserva
  CONSTRAINT fk_opinion_reserva FOREIGN KEY (id_reserva)
    REFERENCES reserva (id_reserva) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;
