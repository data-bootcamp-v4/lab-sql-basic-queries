Use sakila;

SHOW tables;

SELECT * FROM actor;

SELECT * FROM film;

SELECT * FROM customer;

SELECT title from film;

SELECT name AS language from language;

SELECT first_name from staff;

SELECT DISTINCT release_year from film;

SELECT COUNT(DISTINCT store_id) from store;

SELECT COUNT(staff_id) from staff;

SELECT 
    (SELECT COUNT(*) FROM inventory) AS total_copies_available,
    (SELECT COUNT(*) FROM rental) AS total_rentals;
    
SELECT COUNT(DISTINCT last_name) AS distinct_last_names
FROM actor;

SELECT title, length
FROM film
ORDER BY length DESC, title ASC
LIMIT 10;

SELECT *
FROM actor
WHERE first_name = 'SCARLETT';










