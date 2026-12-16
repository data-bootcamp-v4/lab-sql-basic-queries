USE sakila;

SHOW TABLES;

SELECT * FROM actor;

SELECT * FROM film;

SELECT * FROM customer;

SELECT name AS language
FROM language;

SELECT first_name 
FROM staff;

SELECT DISTINCT release_year
FROM film;

SELECT COUNT(*)
FROM store;

SELECT COUNT(*) AS number_of_employees
FROM staff;

SELECT COUNT(*) AS films_in_catalogue
FROM film;

SELECT COUNT(*) AS rentals_recorded
FROM rental;

SELECT COUNT(DISTINCT last_name) AS distinct_last_names
FROM actor;

SELECT title, length
FROM film
ORDER BY length DESC
LIMIT 10;

SELECT * FROM actor
WHERE first_name = 'SCARLETT';

SELECT * FROM film
WHERE title LIKE '%ARMAGEDDON%' AND length > 100;

