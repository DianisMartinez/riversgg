
--LA FORMA DE CREAR UNA TABLA
CREATE TABLE pio_fem (
    id SERIAL PRIMARY KEY,
    jugador VARCHAR(50),
    position VARCHAR(50),
    goles INTEGER
);
-- INSERTAR INFO PARA UNA TABLA SI ES QUE AUN NO 
INSERT INTO pio_fem (jugador, position, goles)
VALUES ('Diana gomez', 'mediocampista', 3);

INSERT INTO pio_fem (jugador, position, goles)
VALUES ('Nathaly gomez', 'delantero', 4);

-- POS AQUI UNA FORMA DE UPDATE UN TABLA EN CASO DE ALGO 
update pio_fem
set goles = 5
where jugador = 'Diana gomez';

-- CUANDO QUIERES SELECIONAR ALGO / TAMBIEN SE OCUPA ORDER BY ID ASC PARA ORDENARLO
select * from pio_fem ORDER BY id ASC;

-- 1. Creamos la tabla con el nombre bien escrito
CREATE TABLE patrocinadores (
    id SERIAL PRIMARY KEY,
    marca VARCHAR(50),
    jugador_id INTEGER
);

-- 2. Insertamos los datos (este código ya lo tenías perfecto)
INSERT INTO patrocinadores (marca, jugador_id) VALUES ('Adidas', 1);
INSERT INTO patrocinadores (marca, jugador_id) VALUES ('Nike', 2);

-- OCUPAMOS EL JOIN / INNER 
SELECT pio_fem.jugador ,patrocinadores.marca
FROM pio_fem
INNER JOIN patrocinadores
ON pio_fem.id = patrocinadores.jugador_id;
-- INSERTAMOS UNA NUEVA JUGADODAAA
INSERT INTO pio_fem (jugador, position, goles)
VALUES ('Eliana mena', 'delantera', 7);
