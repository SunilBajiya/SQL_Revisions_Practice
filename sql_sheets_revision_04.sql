-- natural join, kind of join as  natural join , it act as as inner joins,
-- if used the where to give the comman data from both tables.
-- natural join --- to get the data 
-- natural jon , act as the inner join same, when coloumas are the same , both tables. 

-- natural join when  very bad , join, in sql, if column name is saned this act as inner join, if not comm


-- cross join is cartication , join , that multiply each 


-- Three way of connect with the Inner Join


use sakila;
desc actor;
select a.actor_id, a.first_name,fa.first_name,fa.film_id from actor as a
join film_actor as fa where a.actor_id = fa.actor_id;


-- kis actor ne kitne movies me kam , alter


select a.first_name, count(fa.film_id) from actor as a 
join film_actor as fa where a.actor_id = fa.actor_id 
group by a.first_name order by   count(fa.film_id) desc;



-- aab join sekhyge with 3 tables 

select a.actor_id,f.film_id,a.first_name,f.title as film_name, count(fa.film_id) from actor as a 
left  join film_actor as fa on a.actor_id = fa.actor_id
join film as f where f.film_id = fa.film_id
group by a.first_name order by a.actor_id,f.film_id;


--  another way to join the table

select act.actor_id, act.first_name, factor.film_id, film.title from actor as act 
join film_actor as factor
where act.actor_id=factor.actor_id and factor.film_id = film.film_id;



-- get the city name and the district where the district don't have that Noord -- jo nhi ho 
-- get the total number of cites , present in each country having the population greater then 1.5 lacks 
-- get the district name which has more then 2 cities 




use world;
desc city;

-- get the city name and the district where the district don't have that Noord -- jo nhi ho 


select * from city;

select *  from city where  Distict Not  like "%Noord%" limit 1000;



show tables;

-- get the total number of cites , present in each country having the population greater then 1.5 lacks 
select  CountryCode, from city where  Population> 150000 group by CountryCode  ;

-- get the district name which has more then 2 cities 

select District, CountryCode from city group by CountryCode having count(Name)>2;


-- used thw world databases start with  questions .

-- used the country 
-- find the city name the, country code and the country name where the country popultion 50000
-- get the district and the total popultions  of each each country (group by on country )
-- get the totle number of countres present in each Countinent havinf Independece year after  1920;
--  get the agv surface arean , get the  toal popltion aver life expactancy and the total number of continetnt avialble in each resgion;


select * from city;
select * from country;
-- find the city name the, country code and the country name where the country popultion 50000


select ci.Name as CityName , ci.CountryCode , ci.Population from city as ci join country as co where co.Name = ci.Name and ci.Population>50000 ;


-- get the district and the total popultions  of each each country (group by on country )

select Name,District  ,sum(Population) as Total_Population from city group by Name;




-- get the totle number of countres present in each Countinent havinf Independece year after  1920;
select 


-- sub querry 

-- constrants   are the HW tommarow

