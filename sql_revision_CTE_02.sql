use regex1;



drop table employees;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(100),
    manager_id INT NULL
);


INSERT INTO employees (employee_id, name, manager_id) VALUES
(1, 'Alice', NULL),       -- CEO
(2, 'Bob', 1),            -- Reports to Alice
(3, 'Carol', 1),          -- Reports to Alice
(4, 'David', 2),          -- Reports to Bob
(5, 'Eve', 2),            -- Reports to Bob
(6, 'Frank', 3),          -- Reports to Carol
(7, 'Grace', 4);          -- Reports to David

select * from employees;

with  recursive  cte  as
(select employee_id, name, manager_id, 1 as levels
from employees where manager_id is null 

union
select etemp.employee_id,etemp.name,etemp.manager_id, levels+1 from employees as etemp join cte where etemp.manager_id =cte.employee_id)
select * from cte;



-- what is vies , why you used , view vs cte , what are the comman diffrence , 
-- learning assigment , metrilizaged view vs non Metrilizaged view - mysql not support 



