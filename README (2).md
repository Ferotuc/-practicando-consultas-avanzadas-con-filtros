# Práctica DML/DQL con PostgreSQL — Base de Datos **Chinook**

Este paquete incluye:
- `chinook_practica_dml.sql`: archivo con las 10 consultas solicitadas.
- `README.md`: explicación de qué hace y qué devuelve cada consulta, más instrucciones de ejecución.

---

## 0) Restaurar Chinook

### Con DataGrip
1. Crea la base:
   ```sql
   CREATE DATABASE chinook;
   ```
2. Abre `Chinook_PostgreSql.sql`, apunta la consola a **chinook** y ejecútalo.
3. Verifica:
   ```sql
   SELECT COUNT(*) FROM customer;
   SELECT COUNT(*) FROM track;
   ```

### Con Docker + psql
```bash
docker exec -it postgres-db psql -U postgres -c "CREATE DATABASE chinook;"
docker cp ./Chinook_PostgreSql.sql postgres-db:/tmp/Chinook_PostgreSql.sql
docker exec -it postgres-db psql -U postgres -d chinook -f /tmp/Chinook_PostgreSql.sql
docker exec -it postgres-db psql -U postgres -d chinook -c "SELECT COUNT(*) FROM customer;"
```

> Nota: Identificadores no entrecomillados quedan en minúsculas (`customer`, `first_name`, etc.).

---

## 1) Clientes de Brasil
**SQL**
```sql
SELECT first_name, last_name, email
FROM customer
WHERE country = 'Brazil'
ORDER BY LOWER(last_name), LOWER(first_name);
```
**Hace:** Filtra por país = Brazil y ordena sin importar mayúsculas.  
**Devuelve:** `first_name`, `last_name`, `email` de esos clientes.

---

## 2) Álbumes del artista 'AC/DC'
**SQL**
```sql
SELECT a.title
FROM album a
JOIN artist ar ON ar.artist_id = a.artist_id
WHERE ar.name = 'AC/DC'
ORDER BY a.title;
```
**Hace:** Une `album` con `artist` y filtra por `AC/DC`.  
**Devuelve:** Títulos de álbumes del artista, ordenados alfabéticamente.

---

## 3) Canciones con “love” (ignora mayúsculas)
**SQL**
```sql
SELECT track_id, name, album_id
FROM track
WHERE name ILIKE '%love%'
ORDER BY track_id;
```
**Hace:** Busca “love” en `name` con `ILIKE` (case-insensitive).  
**Devuelve:** `track_id`, `name`, `album_id` de coincidencias.

---

## 4) Facturas mayores a 10 dólares
**SQL**
```sql
SELECT invoice_id, invoice_date, billing_country, total
FROM invoice
WHERE total > 10.00
ORDER BY total DESC, invoice_id DESC;
```
**Hace:** Filtra facturas con `total > 10`.  
**Devuelve:** `invoice_id`, `invoice_date`, `billing_country`, `total` en orden descendente.

---

## 5) Los 5 clientes más recientes
**SQL**
```sql
SELECT customer_id, first_name, last_name, country
FROM customer
ORDER BY customer_id DESC
LIMIT 5;
```
**Hace:** Toma los IDs más altos (más recientes).  
**Devuelve:** 5 clientes con mayor `customer_id`.

---

## 6) Canciones de más de 5 minutos
**SQL**
```sql
SELECT track_id, name, ROUND(milliseconds/60000.0, 2) AS minutes
FROM track
WHERE milliseconds > 300000
ORDER BY minutes DESC, track_id;
```
**Hace:** Convierte `milliseconds` a minutos y filtra > 5 min.  
**Devuelve:** `track_id`, `name`, `minutes` redondeados a 2 decimales.

---

## 7) Cantidad de clientes por país
**SQL**
```sql
SELECT country, COUNT(*) AS clientes
FROM customer
GROUP BY country
ORDER BY clientes DESC, country ASC;
```
**Hace:** Agrupa por país y cuenta clientes.  
**Devuelve:** `country` y `clientes`, ordenado por cantidad descendente.

---

## 8) Empleados 'Sales Support Agent'
**SQL**
```sql
SELECT employee_id, first_name, last_name, title, hire_date
FROM employee
WHERE title = 'Sales Support Agent'
ORDER BY last_name, first_name;
```
**Hace:** Filtra por el `title` dado.  
**Devuelve:** Datos de empleados con ese título, ordenados por nombre.

---

## 9) Top 10 canciones más largas
**SQL**
```sql
SELECT track_id, name, ROUND(milliseconds/60000.0, 2) AS minutes
FROM track
ORDER BY milliseconds DESC
LIMIT 10;
```
**Hace:** Ordena por duración y toma 10 primeras.  
**Devuelve:** `track_id`, `name`, `minutes` de las 10 más largas.

---

## 10) Clientes cuyo apellido inicia con “S”
**SQL**
```sql
SELECT customer_id, first_name, last_name, country
FROM customer
WHERE last_name ILIKE 'S%'
ORDER BY last_name, first_name;
```
**Hace:** Usa `ILIKE` para apellidos que comienzan con S.  
**Devuelve:** `customer_id`, `first_name`, `last_name`, `country`.

---

## Checklist de requisitos (cumplido)
- LIKE/ILIKE ≥ 2: #3, #10 ✅
- Funciones escalares ≥ 2: `LOWER()` (#1), `ROUND()` (#6/#9) ✅
- ORDER BY ≥ 3: múltiples consultas (#1–#10) ✅
- LIMIT ≥ 2: #5 y #9 ✅
- Operación matemática ≥ 1: conversión a minutos (#6/#9) ✅

## Ejecución en DataGrip
1. Conecta la consola a **chinook**.
2. Abre `chinook_practica_dml.sql`.
3. Ejecuta cada bloque con **Ctrl+Enter** y exporta resultados si necesitas entregarlos.
