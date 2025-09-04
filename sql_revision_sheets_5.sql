
use world;

show tables;

desc city;

desc country;

desc countrylanguage;


select * from city;


select * from city;


use sakila;
-- find the payment id, customer name and the amount where the amount is same as of amount of paymemt id = 5

select * from payment;

select amount from payment where payment_id = 5;



select payment_id , customer_id, amount from payment where amount= (select amount from payment where payment_id=5);


-- payment table  payment id , custoemr id , amount , i nedd too those information , payment id =2 , 3 baraber ho wo 
-- select payment_id , customer_id, amount from payment where amount all (select amount from payment where payment_id=2 or payment_id =3 );


-- > any the minimum  of the sub query.
 -- any opertor iscompare the sacler all the values in the 


--  > any - greater then the munimum value of sub query 
select payment_id , customer_id, amount from payment where amount >any (select amount from payment where payment_id=2 or payment_id =3 );


-- < any , all the value with minimums that less then data  comes 
-- 0.99 , and less any values


-- <=any , all the values , less then and any values , less = 0.99 and less = 5.99 all the values



select payment_id , customer_id, amount from payment where amount >any (select amount from payment where payment_id=2 or payment_id =3 or payment_id = 4);


-- = any all the values return 0.99, 5.99 and 9.99 = all the result will return - it mostly used with the multi row sub queryes 

-- in opertor , specfices values get from the tables that match the condition


-- all  return the all recodes  >all sab me se bada - thoses amount is 9.99 values all the max amount retunrs

-- <all all the rescords where condition in used the minimum values , valus with all the mimimum values returns
select payment_id , customer_id, amount from payment where amount >all (select amount from payment where payment_id=2 or payment_id =3 );


select payment_id , customer_id, amount from payment where amount <all (select amount from payment where payment_id=2 or payment_id =3 );

-- get the name of country the country who population > all  the population amounge the  all the country beloging continent name is North America
-- get the name 
use world;
select payment_id , customer_id, amount from payment where amount <all (select amount from payment where payment_id=2 or payment_id =3 );
select * from country;
select Name, population from country  where population >all(select  population from country where continent ="North America");

-- get the country code , name of country, how life expectnet is same as for the country from urop

select code , Name from country  where LifeExpectancy =any(select  LifeExpectancy from country where continent ="Europe");

-- get the name and contint for the countrys who have got their independence (indep Year) near by the independece year of the country from Asia '
select * from country;
select  IndepYear from country where continent ="Asia";

select  Name, Continent, count(*) from country  where IndepYear >any(select  IndepYear from country where continent ="Asia") and  continent!="Asia" group by  Continent;

-- 


-- kitne ase country , 




