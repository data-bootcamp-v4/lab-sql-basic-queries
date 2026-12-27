USE sakila;

-- 1. Display all available tables in the Sakila database 

SHOW TABLES;

-- 2. Retrieve all the data from the tables actor, film and customer.

SELECT *
FROM actor;

SELECT *
FROM film;

SELECT *
FROM customer;

-- 3. Retrieve the following columns from their respective tables:
-- 3.1 Titles of all films from the film table
SELECT title
FROM film;

-- 3.2 List of languages used in films, with the column aliased as language from the language table
SELECT *
FROM language;

SELECT DISTINCT language.name AS language
FROM language;

-- 3.3 List of first names of all employees from the staff table
SELECT *
FROM staff;

SELECT staff.first_name as first_name
FROM staff;

-- 4. Retrieve unique release years.
SELECT distinct release_year
FROM film;

-- Counting records for database insights:
-- 5.1 Determine the number of stores that the company has.
SELECT COUNT(*) 
FROM store;

-- 5.2 Determine the number of employees that the company has.
SELECT COUNT(staff_id)
FROM staff;

-- 5.3 Determine how many films are available for rent and how many have been rented.
SELECT COUNT(inventory_id) AS total_films_available
FROM inventory;
-- > There are 4581 films in the inventory

SELECT *
FROM rental;

SELECT COUNT(DISTINCT inventory_id) AS films_rented
FROM rental
WHERE return_date IS NULL;
-- > There are 183 book rented (not returned yet)

-- 5.4 Determine the number of distinct last names of the actors in the database
SELECT DISTINCT last_name
FROM actor;

-- 6. Retrieve the 10 longest films.
SELECT film.title, film.length
FROM film
ORDER BY length DESC
LIMIT 10;

-- 7.Use filtering techniques in order to:
-- 7.1 Retrieve all actors with the first name "SCARLETT".

SELECT first_name, last_name
FROM actor
WHERE first_name = "SCARLETT";


