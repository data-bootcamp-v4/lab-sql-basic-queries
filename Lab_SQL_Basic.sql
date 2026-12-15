use sakila;

#1
SHOW TABLES;

#2
SELECT * FROM actor;
SELECT * FROM film;
SELECT * FROM customer;

#3.1
SELECT title FROM film;

#3.2
SELECT name as language FROM language;

#3.3
SELECT first_name FROM staff;

#4
SELECT * FROM film;
SELECT DISTINCT release_year FROM film;

#5.1
SELECT * FROM store;
SELECT count(store_id) FROM store;

#5.2
SELECT * FROM staff;
SELECT count(staff_id) FROM staff;

#5.3
SELECT count(*) FROM film AS availaable_films;
SELECT count(*) FROM rental AS films_rented;

#5.4
SELECT * FROM actor;
SELECT count(DISTINCT last_name) FROM actor;

#6
SELECT * FROM film;
SELECT * FROM film
ORDER BY length DESC
LIMIT 10;

#7.1
SELECT * FROM actor;
SELECT * FROM actor
	WHERE first_name LIKE "Scarlett";
    
#7.2
SELECT * FROM film;
SELECT * FROM film
	WHERE title LIKE "%armageddon%" AND length > 100;
    
#7.3
SELECT * FROM film
	WHERE special_features LIKE "%Behind the Scenes%";