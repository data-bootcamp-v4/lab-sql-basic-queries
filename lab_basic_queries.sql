use sakila;

show tables;


select * from actor;
select * from film;
select * from customer;


select title from film;
select name as language from language;
select first_name from staff;


select distinct release_year from film;


select count(store_id) from store;
select count(staff_id) from staff;

select
    count(*) as total_inventory,
    
    (select count(distinct inventory_id)
     from rental
     where return_date is null) as currently_rented,
     
    count(*) -
    (select count(distinct inventory_id)
     from rental
     where return_date is null) as available_for_rent
     
from inventory;


select count(distinct last_name) from actor;

select title, length from film
order by length desc
limit 10;


select actor_id, first_name from actor
where first_name = "SCARLETT";


select film_id, title, length from film
where title like "%ARMAGEDDON%"
and
length > 100;


select count(*) as films_with_behind_the_scenes
from film
where special_features like "%Behind the Scenes%";



