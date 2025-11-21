CREATE DATABASE IF NOT EXISTS tpi_biblioteca;
USE tpi_biblioteca;

CREATE TABLE ficha_bibliografica (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    eliminado BOOLEAN NOT NULL DEFAULT FALSE,
    isbn VARCHAR(17) UNIQUE,
    clasificacion_dewey VARCHAR(20),
    estanteria VARCHAR(20),
    idioma VARCHAR(30)
);

CREATE TABLE libro (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    eliminado BOOLEAN NOT NULL DEFAULT FALSE,
    titulo VARCHAR(150) NOT NULL,
    autor VARCHAR(120) NOT NULL,
    editorial VARCHAR(100),
    anio_edicion INT,
    ficha_id BIGINT UNIQUE,  -- 1→1: como mucho una ficha por libro
    CONSTRAINT fk_libro_ficha
        FOREIGN KEY (ficha_id) REFERENCES ficha_bibliografica(id)
        ON DELETE SET NULL
);

CREATE INDEX idx_libro_titulo ON libro(titulo);
CREATE INDEX idx_libro_autor ON libro(autor);
