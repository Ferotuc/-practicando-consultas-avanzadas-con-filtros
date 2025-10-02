-- Chinook - Práctica DML/DQL (PostgreSQL)
-- 10 consultas pedidas + ordenamientos, filtros, funciones y cálculos

-- 1) Clientes de Brasil
SELECT first_name, last_name, email
FROM customer
WHERE country = 'Brazil'
ORDER BY LOWER(last_name), LOWER(first_name);

-- 2) Álbumes del artista 'AC/DC'
SELECT a.title
FROM album a
JOIN artist ar ON ar.artist_id = a.artist_id
WHERE ar.name = 'AC/DC'
ORDER BY a.title;

-- 3) Canciones que contengan 'love' (ignora mayúsculas)
SELECT track_id, name, album_id
FROM track
WHERE name ILIKE '%love%'
ORDER BY track_id;

-- 4) Facturas > 10 USD
SELECT invoice_id, invoice_date, billing_country, total
FROM invoice
WHERE total > 10.00
ORDER BY total DESC, invoice_id DESC;

-- 5) Los 5 clientes más recientes por customer_id
SELECT customer_id, first_name, last_name, country
FROM customer
ORDER BY customer_id DESC
LIMIT 5;

-- 6) Canciones de más de 5 minutos (300000 ms)
SELECT track_id, name, ROUND(milliseconds/60000.0, 2) AS minutes
FROM track
WHERE milliseconds > 300000
ORDER BY minutes DESC, track_id;

-- 7) Cantidad de clientes por país
SELECT country, COUNT(*) AS clientes
FROM customer
GROUP BY country
ORDER BY clientes DESC, country ASC;

-- 8) Empleados con título 'Sales Support Agent'
SELECT employee_id, first_name, last_name, title, hire_date
FROM employee
WHERE title = 'Sales Support Agent'
ORDER BY last_name, first_name;

-- 9) Top 10 canciones más largas
SELECT track_id, name, ROUND(milliseconds/60000.0, 2) AS minutes
FROM track
ORDER BY milliseconds DESC
LIMIT 10;

-- 10) Clientes cuyo apellido empieza con 'S'
SELECT customer_id, first_name, last_name, country
FROM customer
WHERE last_name ILIKE 'S%'
ORDER BY last_name, first_name;

-- Verificaciones opcionales
-- SELECT COUNT(*) FROM customer;
-- SELECT COUNT(*) FROM album;
-- SELECT COUNT(*) FROM artist;
-- SELECT COUNT(*) FROM track;
-- SELECT COUNT(*) FROM invoice;
