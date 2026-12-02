-- Exercise 1
USE sakila;

SHOW TABLES;

-- Exercise 2
SELECT * FROM actor;

SELECT * FROM film;

SELECT * FROM customer;

-- 3.1
SELECT title FROM film;

-- 3.2
SELECT name AS language FROM language;

-- 3.3
SELECT first_name FROM staff;

-- Exercise 4
SELECT DISTINCT release_year
FROM film;

-- 5.1 - How many stores does the company have?
SELECT COUNT(*) AS total_stores
FROM store;

-- 5.2 - How many employees does the company have?
SELECT COUNT(*) AS total_employees
FROM staff;

-- 5.3 - How many films are available for rent, and how many have been rented?
SELECT COUNT(DISTINCT film_id) AS available_films
FROM inventory;

-- Number of different films that have been rented
SELECT COUNT(DISTINCT inventory.film_id) AS rented_films
FROM rental
JOIN inventory
ON rental.inventory_id = inventory.inventory_id;

-- 5.4 - - How many distinct actor last names are there?
SELECT COUNT(DISTINCT last_name) AS unique_last_names
FROM actor;

-- Exercise 6
SELECT title, length
FROM film
ORDER BY length DESC
LIMIT 10;

-- Exercise 7.1
SELECT *
FROM actor
WHERE first_name = 'SCARLETT';

-- Exercise 7.2 - all movies with ARMAGEDDON in their title + duration longer than 100 minutes
SELECT *
FROM film
WHERE title LIKE "%ARMAGEDDON%"
AND length > 100; 

-- Exercise 7.3 - films with behind the Scenes content
SELECT COUNT(*) AS total_films
FROM film
WHERE special_features LIKE '%behind the scenes%';