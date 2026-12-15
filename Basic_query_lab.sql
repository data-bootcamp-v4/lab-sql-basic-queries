SHOW DATABASES;
USE sakila;


# 1. Displaying all available tables in the Sakila database
SHOW TABLES;



# 2. Retrieving all the data from the tables actor, film and customer.
SELECT * FROM actor;
SELECT * FROM film;
SELECT * FROM customer;


# 3.1 Titles of all films from the film table
SELECT title FROM film;



# 3.2 List of languages used in films, with the column aliased as language from the language table
SELECT name AS language FROM language;



# 3.3 List of first names of all employees from the staff table
SELECT first_name from staff;



# 4. Retrieving unique release years
Select distinct release_year from film;



# 5.1 Determine the number of stores that the company has
SELECT COUNT(*) AS nr_of_stores from store;



# 5.2 Determine the number of employees that the company has.
SELECT COUNT(*) AS nr_of_employees from staff;



# 5.3 Determine how many films are available for rent and how many have been rented.
SELECT COUNT(CASE WHEN return_date IS NULL THEN 1 END) AS nr_of_rented_films,
COUNT(CASE WHEN return_date IS NOT NULL THEN 1 END) AS total_available_for_rent
FROM rental;



# 5.4 Determine the number of distinct last names of the actors in the database.
SElECT COUNT(DISTINCT last_name) as nr_of_unique_last_name from actor;


# 6. Retrieving the 10 longest films
select title,length 
from film
	ORDER BY length DESC
	Limit 10;



# 7.1. Retrieving all actors with the first name "SCARLETT"
SELECT * FROM actor
	Where first_name ='SCARLETT';



# 7.2. Retrieving all movies that have ARMAGEDDON in their title and have a duration longer than 100 minutes
Select * from film
	Where length >100 and title Like '%ARMAGEDDON%';



# 7.3. Determining the number of films that include Behind the Scenes content
Select COUNT(*) AS nr_of_film_with_BTS from film
	Where LOWER(special_features) LIKE '%behind the scenes%';

    



































