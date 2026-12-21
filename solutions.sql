-- =====================================================
-- LAB | SQL Basic Queries (Sakila)
-- Author: Ali Gasanov
-- =====================================================

USE sakila;

-- 1. Display all available tables in the Sakila database
SHOW TABLES;

SHOW FULL TABLES;

-- 2. Retrieve all the data from the tables actor, film and customer
SELECT * FROM actor;
SELECT * FROM film;
SELECT * FROM customer;

-- 3.1 Titles of all films from the film table
SELECT title FROM film;

-- 3.2 List of languages, with the column aliased as language
SELECT name AS language FROM language;

-- 3.3 First names of all employees from the staff table
SELECT first_name FROM staff;

SELECT release_year FROM film;

-- 4. Retrieve unique release years
SELECT DISTINCT release_year FROM film;

-- 5.1 Number of stores
SELECT COUNT(*) AS number_of_stores FROM store;

-- 5.2 Number of employees
SELECT COUNT(*) AS number_of_employees FROM staff;


-- 5.3 Films available for rent (copies in inventory) and films rented (all rentals)
SELECT COUNT(*) AS films_available_for_rent FROM inventory;
SELECT COUNT(*) AS films_rented FROM rental;

SELECT COUNT(DISTINCT film_id) FROM inventory;

-- 5.4 Number of distinct last names of the actors
SELECT COUNT(DISTINCT last_name) AS distinct_last_names FROM actor;

-- 6. The 10 longest films
SELECT title, length
FROM film
ORDER BY length DESC
LIMIT 10;

-- 7.1 Actors with the first name SCARLETT
SELECT *
FROM actor
WHERE first_name = 'SCARLETT';

-- 7.2 BONUS: Films with ARMAGEDDON in the title and longer than 100 minutes
SELECT title, length
FROM film
WHERE title LIKE '%ARMAGEDDON%'
  AND length > 100;
  
  
  -- 7.3 BONUS: Number of films that include Behind the Scenes content
SELECT COUNT(*) AS behind_the_scenes_films
FROM film
WHERE special_features LIKE '%Behind the Scenes%';