use sakila;
-- 1
show tables;
-- 2
select * from actor;
select * from film;
select * from customer;
-- 3
select title from film;
select name as Language from language;
select first_name from staff;
-- 4
select DISTINCT release_year from film;
-- 5
select count(store_id) from store;

select count(staff_id) from staff;


-- available for rent
select count(*) from inventory;
-- currently rented
select count(rental_id) from rental
where return_date is null;
-- actor names
select count(DISTINCT last_name) from actor;
-- longest films
select title, length from film
order by length desc
limit 10;

-- scarlett 
select first_name from actor
where first_name = "scarlett"


