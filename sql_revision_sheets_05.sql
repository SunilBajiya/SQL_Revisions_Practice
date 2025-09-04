-- set operation 
-- union 
use sakila;

-- when to combine the two table and sencond table , 
-- dopulicated values are reomved , 


-- unionall -- it combine but no duplicated are remoced

-- set operation used to combine the two tables results in a tables


select * from actor where actor_id between 1 and 3
union 
select * from actor where actor_id between 3 and 5;



-- when you need to combine the results of two tables , to performes takes ,
-- combine , intersecting , subtrating -
-- set operation peroms all mathmetical operation and give me results.



-- intersect is combine the two table and give me the comman result from the both table , is used


-- except -
-- its say phle me kinte recodes h jo 2 me nhi h 
-- it is result the get




select * from actor where actor_id between 1 and 3
except 
select * from actor where actor_id between 3 and 5;





select * from actor where actor_id between 1 and 3
intersect 
select * from actor where actor_id between 3 and 5;

-- it give us the comman result in the 



------------------------ CTE -- - - - -- - - --  - - - - - --  -- - - - -  


-- it is temperary table result that store the result till the reuslt the scope in the ; 


-- recursive cte in sql

-- a recursive comman table express in back in hireclikal struct format in desins . 
-- it is feature , where cte is used again and again used the based on the certaion contion is runs 

-- recusive cte in comman table express is used by the again and again 
-- it is tree like struece flow. 
-- explems ;- An Employees find out how is top leader and Bose of this company

with cte as (
select 1 as Num)

select * from cte;

with recursive cte as(
select 1 as num
union 
select num+1 from cte where num<6
)

select * from cte;

-- it will requierd the condition specifices firstly .
-- with recursive cte as ( syntax of the recusrive 


with recursive cte as(
select 1 as i , i as factorial
union 
select i+1 ,factorial*(i+1) from cte where i<6
)
select * from cte;



WITH RECURSIVE cte AS (
    SELECT 1 AS i, 1 AS factorial
    UNION
    SELECT i + 1, factorial * (i + 1)
    FROM cte
    WHERE i < 6
)
SELECT * FROM cte;


drop table employees;









