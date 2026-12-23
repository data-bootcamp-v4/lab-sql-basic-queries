USE sakila;
-- display all tables available
SHOW TABLES;
-- retrieve data from all threee tables 
-- Retrieve all actors
SELECT *
FROM actor;

-- Retrieve all films
SELECT *
FROM film;

-- Retrieve all customers
SELECT *
FROM customer;

-- display all film titles 
SELECT title
FROM film;

-- Display languages and rename the column as language
SELECT name AS language
FROM language;
-- Display first names of all employees
SELECT first_name
FROM staff;
--  the number of stores
SELECT COUNT(*) AS total_stores
FROM store;
-- the number of employees
SELECT COUNT(*) AS total_employees
FROM staff;
-- how many films are available for rent and how many have been rented
-- Number of films available in inventory
SELECT COUNT(DISTINCT film_id) AS available_films
FROM inventory;

-- Number of films rented (rental transactions)
SELECT COUNT(*) AS total_rentals
FROM rental;
-- Count distinct actor last names
SELECT COUNT(DISTINCT last_name) AS unique_actor_last_names
FROM actor;
-- Challenge 6
SELECT title, length
FROM film
ORDER BY length DESC
LIMIT 10;
-- challenge 7
-- Retrieve all actors named SCARLETT
SELECT *
FROM actor
WHERE first_name = 'SCARLETT';
-- Find movies containing ARMAGEDDON with a duration longer than 100 minutes
SELECT title, length
FROM film
WHERE title LIKE '%ARMAGEDDON%'
AND length > 100;
-- Count films that include Behind the Scenes content
SELECT COUNT(*) AS films_with_behind_the_scenes
FROM film
WHERE special_features LIKE '%Behind the Scenes%';



