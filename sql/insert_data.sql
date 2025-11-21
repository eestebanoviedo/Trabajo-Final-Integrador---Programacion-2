USE tpi_biblioteca;

INSERT INTO ficha_bibliografica (isbn, clasificacion_dewey, estanteria, idioma)
VALUES ('9789876543210', '823.912', 'A1', 'Español');

INSERT INTO libro (titulo, autor, editorial, anio_edicion, ficha_id)
VALUES ('El Hobbit', 'J.R.R. Tolkien', 'Minotauro', 1937, 1);
