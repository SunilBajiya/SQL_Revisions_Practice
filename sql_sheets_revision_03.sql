-- 

use sakila;

-- film table has film_id (pk)

select * from film_actor;

select count(film_id) ,count(distinct(film_id)) from film_actor;


-- academa dinosor

select f.film_id, fa.actor_id,f.title, f.release_year from film as f join film_actor as fa where f.film_id = fa.film_id;



-- self join -- why need of self join -- employeedId employeename managerId 

create table employee81 (eid int, ename varchar(20),managerid int);

insert into employee81 values (10,"yash",null),(11,"aman",12),(12,"nana",10), (13,"happy singh",11);

select * from employee81;


-- aggregate , sub querys , join, DQL, more focues on 
select e.eid as Employeeid , e.ename  as employee_name, m.ename as manger_name from employee81 as e  join employee81 as m where e.managerid = m.eid;
-- when a table combine itself , 





-- 


CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    PrerequisiteCourseID INT,
    FOREIGN KEY (PrerequisiteCourseID) REFERENCES Courses(CourseID)
);


INSERT INTO Courses (CourseID, CourseName, PrerequisiteCourseID)
VALUES
    (1, 'Intro to Programming', NULL),
    (2, 'Data Structures', 1),
    (3, 'Algorithms', 2),
    (4, 'Databases', 1),
    (5, 'Advanced Databases', 4),
    (6, 'Computer Networks', NULL),
    (7, 'Operating Systems', 2),
    (8, 'Computer Architecture', 1),
    (9, 'Machine Learning', 3),
    (10, 'Artificial Intelligence', 3),
    (11, 'Deep Learning', 9),
    (12, 'Compiler Design', 7),
    (13, 'Cloud Computing', 6),
    (14, 'Cybersecurity Fundamentals', 6),
    (15, 'Blockchain Technology', 14);
    

desc courses;

select * from courses;

select  c.CourseID , c.CourseName,preRec.CourseName as Prerequisite_course from  courses as c
 left join courses as preRec on c.PrerequisiteCourseID = preRec.CourseID; 
 
 -- this is called the self join , not is the self join ..


