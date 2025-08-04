CREATE TABLE productos_shopXpress (
    id INT SERIAL PRIMARY KEY, 
    nombre VARCHAR(100), 
    descripcion TEXT, 
    precio NUMERIC(10,2), 
    stock INT
);

INSERT INTO productos_shopXpress (nombre, descripcion, precio, stock)
            VALUES ('Iphone 14promax', 'Tecnologia', 999, 20),
                    ('Cama', 'Hogar', 200, 10),
                    ('Escritorio', 'Oficina', 230, 15),
                    ('Laptop 13"', 'Tecnologia', 1100, 5),
                    ('Almohada', 'Hogar', 10, 100);

/* LEER (SELECT):
Lista todos los productos con su nombre y precio.*/

SELECT * FROM productos_shopXpress;

/* ACTUALIZAR:

Actualiza el nombre de un producto.

Cambia el stock de un producto a 0 (simula agotado)*/

UPDATE productos_shopXpress
    SET nombre = 'Cama Queen'
    WHERE id = 2;

UPDATE productos_shopXpress
    SET stock = 0
    WHERE id = 4;

/* BORRAR: 
Elimina un producto cuyo stock sea 0 */

DELETE FROM productos_shopXpress WHERE id = 4;

/* Lista todos los productos con precio mayor a 100.
Muestra las órdenes realizadas hoy*/

SELECT * FROM productos_shopXpress WHERE precio > 100;

/* Crea una consulta que muestre si un producto tiene “stock bajo” 
(por ejemplo, menos de 5 unidades).
Lista todos los clientes con más de una orden */

SELECT nombre, stock,
    CASE
        WHEN stock >= 20 THEN 'Disponibles'
        WHEN stock BETWEEN 1 AND 5 THEN 'No te quedes sin el tuyo'
        WHEN stock = 0 THEN 'Agotado'
    END AS "Disponibilidad"
FROM productos_shopXpress ORDER BY "Disponibilidad" ASC;

/* 7.	DISTINCT y ORDER BY:
Muestra los distintos valores de precios disponibles en productos.
Ordena los productos por precio descendente */

SELECT DISTINCT precio FROM productos_shopXpress;

SELECT nombre, precio FROM productos_shopXpress ORDER BY precio DESC;

/* COUNT y Paginación:
o	Cuenta cuántos productos hay con stock mayor a 0.
o	Muestra los 3 primeros productos más baratos (paginación usando LIMIT y OFFSET)*/

SELECT COUNT(*) FROM productos_shopXpress WHERE stock > 0;

SELECT nombre, precio FROM productos_shopXpress ORDER BY precio ASC LIMIT 3 OFFSET 0; 




