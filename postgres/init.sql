CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(200) NOT NULL,
    ciudad VARCHAR(100),
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO clientes (nombre, email, ciudad)
VALUES
('Ana García', 'ana@test.com', 'Madrid'),
('Luis Pérez', 'luis@test.com', 'Barcelona'),
('María López', 'maria@test.com', 'Valencia');

CREATE PUBLICATION fabric_publication FOR TABLE clientes;
