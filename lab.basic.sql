-- 1. Display tables in Sakila database
USE Sakila;
SHOW TABLES; 

-- 2. Retrieve all the data from the tables actor, film and customer.
SELECT * FROM actor;
SELECT * FROM film;
SELECT * FROM customer;


-- 3. Retrieve the following columns from their respective tables:

-- 3.1 Titles of all films from the film table
SELECT title
FROM film;

-- 3.2 List of languages used in films, with the column aliased as language from the language table
SELECT name AS language 
FROM language;


-- 3.3 List of first names of all employees from the staff table
SELECT first_name 
FROM staff;

-- 4. Retrieve unique realese years
SELECT DISTINCT release_year 
FROM film;
-- 5 Counting records for database insights:

-- 5.1 Determine the number of stores that the company has.
SELECT COUNT(store_id) AS total_stores 
FROM store;

-- 5.2 Number of employees that the company has
SELECT COUNT(staff_id) AS total_employees
FROM staff;

-- 5.3 Films available for rent vs. films that have been rented
SELECT COUNT(inventory_id) AS films_avaliable_for_rent
FROM inventory;
-- films that have been rented
SELECT COUNT(rental_id) AS total_films_rented 
FROM rental;
-- 5.4 Number of distinct last names of the actors
SELECT COUNT(DISTINCT last_name) AS actor_last_names
FROM actor;

-- 6. Retrieve the 10 longest films.
SELECT title, length 
FROM film
ORDER BY length DESC
LIMIT 10;

-- 7.1 Retrieve all actors with the first name "SCARLETT"
SELECT * 
FROM actor
WHERE first_name = "SCARLETT";

-- 7.2 BONUS: Retrieve all movies that have "ARMAGEDDON" in their title and a duration longer than 100 minutes
SELECT * 
FROM film
WHERE title LIKE '%ARMAGEDDON%' 
  AND length > 100;
-- 7.3 Determine the number of films that include "Behind the Scenes" content
SELECT COUNT(film_id) AS total_behind_the_scenes_films
FROM film
WHERE special_features LIKE '%Behind the Scenes%';




