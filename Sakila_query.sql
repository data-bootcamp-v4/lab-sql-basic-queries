#drop database Sakila;
use sakila;

show full tables;

SELECT COUNT(*) FROM film;

SELECT COUNT(*) FROM film_text;

SELECT * FROM actor;

SELECT * FROM film;

SELECT * FROM customer;

SELECT title FROM film;

SELECT * FROM language;

SELECT name AS language FROM language;

SELECT * FROM staff;

SELECT first_name, last_name FROM staff;

#Retrieve unique release years
SELECT  DISTINCT release_year FROM film;

#Counting records for database insights
# number of stores that the company 
SELECT * FROM store;

SELECT COUNT(DISTINCT store_id) FROM store;

#number of employees that the company has
SELECT COUNT(DISTINCT staff_id) FROM staff;

#how many films are available for rent and how many have been rented
SELECT * FROM film;

SELECT COUNT(DISTINCT film_id) FROM film;

SELECT COUNT(DISTINCT film_id) FROM film
	WHERE rental_rate > 0 ;

#number of distinct last names of the actors in the database
SELECT COUNT(DISTINCT last_name) FROM actor;

#Retrieve the 10 longest films
DESCRIBE film;

SELECT title, length FROM film ORDER BY length DESC LIMIT 10;

#but other with the same lenght are left out of above listing
#SELECT title, length, DENSE_RANK() OVER (ORDER BY length DESC) AS lenght_rank FROM film ORDER BY length DESC LIMIT 10;
SELECT title, length, DENSE_RANK() OVER (ORDER BY length DESC) AS lenght_rank FROM film ORDER BY length DESC;
SELECT * FROM (SELECT title, length,
 DENSE_RANK() OVER (ORDER BY length DESC) AS length_rank
 FROM film) AS ranked_films
 WHERE length_rank <= 10
 ORDER BY length_rank;

#all actors with the first name "SCARLETT"
SELECT * FROM actor
WHERE first_name = "SCARLETT";

#all movies that have ARMAGEDDON in their title and have a duration longer than 100 minutes
SELECT title, length FROM film
WHERE (title LIKE "%ARMAGEDDON%") AND length > 100;

#number of films that include Behind the Scenes content
SELECT COUNT(*) FROM film
#WHERE special_features IS NOT NULL;
WHERE (special_features LIKE '%Behind the Scenes%');
