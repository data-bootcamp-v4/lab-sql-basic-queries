use sakila;

show tables;

describe actor;

select*
from actor;

select*
 from film;
 
 select*
 from customer;
 
 select title
 from film;
 
 select language_id as language
 from language;
 
 select first_name
 from staff;
 
 select distinct release_year
 from sakila.film;
 
-- 5. Countin records for database insights

select count(*) store
from store;
 
select count(*) as employees
from staff;

select distinct last_name
from actor;

-- 6. Retrieve the 10 longest films

select length, title
from sakila.film
order by length desc
limit 10;

-- 7.Filtering techniques

select first_name
from actor
where first_name like '%scarlett%';

-- 7.2
select  film.title, film.length
from film
where title like'%armageddon%'
order by length asc;

-- 7.3

select special_features
from film;

select count(*)
from film
where special_features like '%behind the scenes%';






