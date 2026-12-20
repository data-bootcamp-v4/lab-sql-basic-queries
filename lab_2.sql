USE sakila;

show tables;

select * from actor;
select * from film;
select * from customer;

select title from film;
select name as language from language;
select first_name from staff;

select distinct release_year from film;

select count(*) as stores from store;
select count(*) as staff_count from staff;
select count(*) as avail from inventory;
select count(*) as rented from rental;
select count(distinct last_name) as ln_cnt from actor;

select title, length from film order by length desc limit 10;

select * from actor where first_name = 'SCARLETT';

select * from film where title like '%ARMAGEDDON%' and length > 100;

select count(*) as bts from film where special_features like '%Behind the Scenes%';