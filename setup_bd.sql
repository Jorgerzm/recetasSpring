CREATE DATABASE IF NOT EXISTS bd_recetas
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE bd_recetas;

-- Tabla Dificultades
CREATE TABLE IF NOT EXISTS Dificultades (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    dificultad VARCHAR(20) NOT NULL
);

-- Tabla Recetas
CREATE TABLE IF NOT EXISTS Recetas (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    nombre        VARCHAR(100) NOT NULL,
    FK_dificultad INT NOT NULL,
    CONSTRAINT fk_dificultad
        FOREIGN KEY (FK_dificultad)
        REFERENCES Dificultades(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

--  Datos iniciales: Dificultades
INSERT INTO Dificultades (dificultad) VALUES
    ('Fácil'),
    ('Normal'),
    ('Difícil');

-- Datos iniciales: Recetas
INSERT INTO Recetas (nombre, FK_dificultad) VALUES
    ('Tortilla de patatas',    1),
    ('Gazpacho andaluz',       1),
    ('Ensalada César',         1),
    ('Croquetas de jamón',     2),
    ('Risotto de setas',       2),
    ('Crema catalana',         2),
    ('Pulpo a la gallega',     2),
    ('Paella valenciana',      3),
    ('Cocido madrileño',       3),
    ('Solomillo Wellington',   3);

-- Usuario de la aplicación
CREATE USER IF NOT EXISTS 'usr_recetas'@'localhost'
    IDENTIFIED BY 'pass_recetas';

GRANT SELECT, INSERT, UPDATE, DELETE
    ON bd_recetas.*
    TO 'usr_recetas'@'localhost';

FLUSH PRIVILEGES;