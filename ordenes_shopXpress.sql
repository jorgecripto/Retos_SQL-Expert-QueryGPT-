CREATE TABLE ordenes_shopXpress (
    id INT SERIAL PRIMARY KEY, 
    cliente_id INT REFERENCES clientes_shopXpress(id),
    fecha TIMESTAMP DEFAULT current_timestamp, 
    total NUMERIC(10,2)
);

INSERT INTO ordenes_shopXpress (cliente_id, fecha, total)
            VALUES (1, '2025-01-01 05:30:25', 1325.23),
                    (2, '2025-06-28 08:45:12', 115.20), 
                    (3, '2025-05-22 10:50:23', 542.26);

/* ordenes realizadas hoy*/

SELECT * FROM ordenes_shopXpress WHERE fecha::date = CURRENT_DATE;

--Lista todos los clientes con más de una orden

SELECT cliente_id, COUNT(*) AS "Numero de ordenes" FROM ordenes_shopXpress
    GROUP BY cliente_id HAVING COUNT(*) > 1;
    --hola mundo animal 
