USE sakila;

SHOW FULL TABLES;

SELECT * FROM actor;

SELECT * FROM film;

SELECT * FROM customer;

SELECT title FROM film;

SELECT name AS language
FROM language;
    
SELECT first_name FROM staff;

SELECT DISTINCT release_year
FROM film;

SELECT COUNT(*) AS total_stores
FROM store;

SELECT COUNT(*) AS total_employees
FROM staff;

SELECT COUNT(*) AS total_films_available
FROM inventory;

SELECT COUNT(*) AS total_films_rented
FROM rental;

SELECT COUNT(DISTINCT last_name)
FROM actor; 

SELECT title, length FROM film
ORDER BY length DESC
LIMIT 10;

SELECT * FROM actor 
WHERE first_name = 'SCARLETT';