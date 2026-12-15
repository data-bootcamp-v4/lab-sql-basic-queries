USE sakila;
SHOW TABLES;
SELECT * FROM actor;

SELECT * FROM film;

SELECT * FROM customer;
SELECT title
FROM film;
SELECT name AS language
FROM language;
SELECT first_name
FROM staff;
SELECT DISTINCT release_year
FROM film;
SELECT COUNT(*) AS total_stores
FROM store;
SELECT COUNT(*) AS total_employees
FROM staff;
SELECT COUNT(*) AS total_films
FROM film;
SELECT COUNT(*) AS total_rentals
FROM rental;
SELECT COUNT(DISTINCT inventory.film_id) AS films_rented
FROM rental
JOIN inventory
ON rental.inventory_id = inventory.inventory_id;
SELECT COUNT(DISTINCT last_name) AS unique_last_names
FROM actor;
SELECT title, length
FROM film
ORDER BY length DESC
LIMIT 10;
SELECT *
FROM actor
WHERE first_name = 'SCARLETT';
SELECT title, length
FROM film
WHERE title LIKE '%ARMAGEDDON%'
AND length > 100;
SELECT COUNT(*) AS films_behind_the_scenes
FROM film
WHERE special_features LIKE '%Behind the Scenes%';