#1
use sakila ; 

#2
select * from actor ; 
select * from film ; 
select * from customer ; 

#3 
select title from film ; 

select * from language ; 
#lanuage id is also in the film column 

select distinct l.name as language
from language as l 
join film as f on l.language_id; 

select * from staff; 
select first_name from staff ; 

#4 
select distinct release_year from film; 

#5 
select * from store ; 
select count(store_id) as numberOfStores from store ; 

select count(staff_id) as numberOfworkers from staff ; 


select * from inventory ;
select count(inventory_id) as FilmsforRent from inventory; 
select count(rental_id) as MoviesForRent from rental ; 

select * from actor; 
select count( distinct last_name) as lastNames from  actor ; 

#6
select * from film ; 

select title, length from film 
order by length desc 
limit 10
; 

#7 
select * from actor; 
select first_name from actor
where first_name = "SCARLETT" ;  

select * from film; 
select title from film 
where title LIKE "%ARMAGEDDON%" 
AND length > 100   ; 

select title, special_features from film 
where special_features like "%Behind the Scenes%"; 
