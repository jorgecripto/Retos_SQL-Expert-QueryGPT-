CREATE TABLE clientes_shopXpress (
    id int SERIAL PRIMARY KEY, 
    nombre VARCHAR(100), 
    correo VARCHAR(100) UNIQUE,
    fecha_registro DATE DEFAULT CURRENT_DATE
);

INSERT INTO clientes_shopXpress (nombre, correo, fecha_registro) 
            VALUES ('Paola', 'paola@gmail.com', '2023-04-22'),
                    ('Dilan', 'dilan@gmail.com', '2022-06-28'),
                    ('Simon', 'simon@gmail.com', '2023-05-22'), 
                    ('Jorge', 'jorge@gmail.com', '2024-11-23'),
                    ('Sandra', 'sandra@gmail.com', '2022-05-22');

/* LEER (SELECT):
Muestra los correos de todos los clientes registrados.*/

SELECT nombre, correo FROM clientes_shopXpress;

/* BORRAR:
Elimina un cliente ficticio (de prueba)*/

DELETE FROM clientes_shopXpress WHERE id = 5;


