-- ==========================================================================
-- schema.sql — Lúmina · Diseño físico (DDL) a partir del modelo lógico (3FN)
-- Marketplace que conecta clientes con fotógrafos.
--
-- Entidades principales: usuario, fotografo, categoria, servicio, reserva, resena
-- Tabla intermedia M:N: favorito (usuario <-> servicio)
-- ==========================================================================

DROP DATABASE IF EXISTS lumina;
CREATE DATABASE lumina
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE lumina;

-- --------------------------------------------------------------------------
-- USUARIO: cualquier persona registrada (cliente o fotógrafo)
-- --------------------------------------------------------------------------
CREATE TABLE usuario (
  id             INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  nombre         VARCHAR(80)   NOT NULL,
  email          VARCHAR(120)  NOT NULL,
  password_hash  VARCHAR(255)  NOT NULL,
  telefono       VARCHAR(20)   NULL,
  rol            ENUM('cliente', 'fotografo') NOT NULL DEFAULT 'cliente',
  creado_en      TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  CONSTRAINT uq_usuario_email UNIQUE (email)
) ENGINE=InnoDB;

-- --------------------------------------------------------------------------
-- FOTOGRAFO: perfil profesional de un usuario (relación 1:1 con usuario)
-- --------------------------------------------------------------------------
CREATE TABLE fotografo (
  id           INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  usuario_id   INT UNSIGNED  NOT NULL,
  ciudad       VARCHAR(60)   NOT NULL,
  bio          TEXT          NULL,
  anios_exp    TINYINT UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (id),
  CONSTRAINT uq_fotografo_usuario UNIQUE (usuario_id),
  -- Si se borra el usuario, desaparece su perfil profesional
  CONSTRAINT fk_fotografo_usuario FOREIGN KEY (usuario_id)
    REFERENCES usuario (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- --------------------------------------------------------------------------
-- CATEGORIA: tipo de sesión (Bodas, Retratos, Familia...)
-- --------------------------------------------------------------------------
CREATE TABLE categoria (
  id       INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre   VARCHAR(40)  NOT NULL,
  slug     VARCHAR(40)  NOT NULL,
  PRIMARY KEY (id),
  CONSTRAINT uq_categoria_nombre UNIQUE (nombre),
  CONSTRAINT uq_categoria_slug   UNIQUE (slug)
) ENGINE=InnoDB;

-- --------------------------------------------------------------------------
-- SERVICIO: lo que ofrece un fotógrafo (lo que se pinta en las tarjetas)
-- --------------------------------------------------------------------------
CREATE TABLE servicio (
  id               INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  fotografo_id     INT UNSIGNED  NOT NULL,
  categoria_id     INT UNSIGNED  NOT NULL,
  titulo           VARCHAR(120)  NOT NULL,
  descripcion      TEXT          NOT NULL,
  precio           DECIMAL(8,2)  NOT NULL,
  duracion_horas   DECIMAL(3,1)  NOT NULL DEFAULT 1.0,
  fotos_incluidas  SMALLINT UNSIGNED NOT NULL DEFAULT 10,
  entrega_horas    SMALLINT UNSIGNED NOT NULL DEFAULT 72,
  imagen           VARCHAR(255)  NOT NULL,
  destacado        BOOLEAN       NOT NULL DEFAULT FALSE,
  creado_en        TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  CONSTRAINT chk_servicio_precio CHECK (precio >= 0),
  -- Borrar un fotógrafo borra sus servicios
  CONSTRAINT fk_servicio_fotografo FOREIGN KEY (fotografo_id)
    REFERENCES fotografo (id) ON DELETE CASCADE ON UPDATE CASCADE,
  -- No se puede borrar una categoría que todavía tiene servicios
  CONSTRAINT fk_servicio_categoria FOREIGN KEY (categoria_id)
    REFERENCES categoria (id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- --------------------------------------------------------------------------
-- RESERVA: un cliente contrata un servicio para una fecha
-- --------------------------------------------------------------------------
CREATE TABLE reserva (
  id            INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  usuario_id    INT UNSIGNED  NOT NULL,
  servicio_id   INT UNSIGNED  NOT NULL,
  fecha_sesion  DATETIME      NOT NULL,
  estado        ENUM('pendiente', 'confirmada', 'completada', 'cancelada') NOT NULL DEFAULT 'pendiente',
  total         DECIMAL(8,2)  NOT NULL,
  notas         VARCHAR(255)  NULL,
  creado_en     TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  -- Las reservas son registros económicos: no se borra un usuario/servicio que tenga reservas
  CONSTRAINT fk_reserva_usuario FOREIGN KEY (usuario_id)
    REFERENCES usuario (id) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_reserva_servicio FOREIGN KEY (servicio_id)
    REFERENCES servicio (id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- --------------------------------------------------------------------------
-- RESENA: valoración de un cliente sobre un servicio (una por cliente y servicio)
-- --------------------------------------------------------------------------
CREATE TABLE resena (
  id           INT UNSIGNED     NOT NULL AUTO_INCREMENT,
  usuario_id   INT UNSIGNED     NOT NULL,
  servicio_id  INT UNSIGNED     NOT NULL,
  puntuacion   TINYINT UNSIGNED NOT NULL,
  comentario   TEXT             NULL,
  creado_en    TIMESTAMP        NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  CONSTRAINT uq_resena_usuario_servicio UNIQUE (usuario_id, servicio_id),
  CONSTRAINT chk_resena_puntuacion CHECK (puntuacion BETWEEN 1 AND 5),
  CONSTRAINT fk_resena_usuario FOREIGN KEY (usuario_id)
    REFERENCES usuario (id) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_resena_servicio FOREIGN KEY (servicio_id)
    REFERENCES servicio (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- --------------------------------------------------------------------------
-- FAVORITO: tabla intermedia M:N entre usuario y servicio
-- --------------------------------------------------------------------------
CREATE TABLE favorito (
  usuario_id   INT UNSIGNED NOT NULL,
  servicio_id  INT UNSIGNED NOT NULL,
  creado_en    TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (usuario_id, servicio_id),
  CONSTRAINT fk_favorito_usuario FOREIGN KEY (usuario_id)
    REFERENCES usuario (id) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_favorito_servicio FOREIGN KEY (servicio_id)
    REFERENCES servicio (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;
