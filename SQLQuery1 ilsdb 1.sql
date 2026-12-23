create database ilsdb1

create table students
(roll_no int,
 name varchar(30),
 class varchar(30),)


 select * from students

 alter table students
 add adress varchar(30)

 alter table students
 drop column adress
 
use ilsdb1
 
 select * from students

 insert into students(roll_no,name,class)
 values(1,'Qurat','ist'),
 (2,'hoor','ist'),
 (3,'noor','3rd')

 update students
 set class = '2nd'
 where roll_no =1


 truncate table students

 drop table students

 select * from students


 create table employ
 (id int,
 name varchar(30),
 salary int,
 deptname varchar(30))

 select * from employ


 insert into employ(id,name,salary,deptname)
 values(1,'qurat',200000,'CS'),
 (2,'Hoor',100000,'HR'),
 (3,'noor',1500000,'sales')

 select name from employ           -- selcts all names from table

 select * from employ              --select employ where id = 2
 where id = 2

 select * from employ             -- select employ where salary is greater than 100000
 where salary > 1000000


 use ilsdb1
 
 /* contraints : these are rules and conditions that are applied ta a table.
 1.Primary key:A combination of NOT NULL and UNIQUE; uniquely identifies each row.

 2:not-null: Ensures a column cannot store NULL values.

 3.unique:Ensures all values in a column are different.

 4.default:Assigns a default value when none is provided.

 5.check:Ensures values meet a specific condition.

 6.foreign key:Creates a relationship between two tables and enforces referential integrity.*/

 drop table employ

 create table employ
 (id int primary key,
 name varchar(30) not null,
 emailid varchar(50) unique,
 address varchar(30) default 'sxr',
 age int check (age>=18),
 SALARY INT)

 select * from employ

 insert into employ(id,name,emailid,address,age)
 values(1,'Qurat','q@gamil.com','sxr',23)

 --PRIMARY KEY ERROR
 insert into employ(id,name,emailid,address,age)
 values(1,'Hoor','h@gamil.com','sxr',21)              -- error becoz of repitition of primary key


 --not null error
 insert into employ(id,emailid,address,age)          --error becoz name can't be put as null
 values(2,'g@gamil.com','sxr',23)


 --unique error
 insert into employ(id,name,emailid,address,age)    -- erroe becoz of repitition of email as it is put as unique
 values(3,'Noor','q@gamil.com','sxr',23)


 --defaut 
 insert into employ(id,name,emailid,age)             --- by default address will get the default value
 values(4,'Saiqa','s@gamil.com',26)

 --check 
 insert into employ(id,name,emailid,address,age)    --- erroe becoz it doestn't meet the specificfic condition we put in check constraints
 values(5,'Bisma','b@gamil.com','BLR',16)


 insert into employ(id,name,emailid)
 values(6,'Arooj','m@gamil.com')

 select * from employ 

 use ilsdb1

/* clauses:filter out data in table
1. FROM:Indicates the tables from which to retrieve data.
2. WHERE:Filters records based on specified conditions, allowing you to retrieve only the data that meets certain criteria.
3. HAVING:Similar to WHERE, but used to filter groups created by GROUP BY based on aggregate values.
4. ORDER BY:Sorts the result set in ascending or descending order based on one or more columns. 
5. GROUP BY:Groups rows that have the same values i
6. TOP:Limits the number of records returned by a query. 
7 .LIKE:similar
*/

DROP TABLE EMPLOY 

SELECT * FROM EMPLOY

INSERT INTO employ (id, name, emailID, address, age, salary)
VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', 'Delhi', 25, 35000),
(2, 'Amit Kumar', 'amit@gmail.com', 'Mumbai', 28, 45000),
(3, 'Priya Singh', 'priya@gmail.com', 'Bangalore', 24, 30000),
(4, 'Neha Verma', 'neha@gmail.com', 'Pune', 27, 40000),
(5, 'Arjun Mehta', 'arjun@gmail.com', 'Jaipur', 30, 55000),
(6, 'Sneha Gupta', 'sneha@gmail.com', 'Chandigarh', 26, 38000),
(7, 'Vikram Singh', 'vikram@gmail.com', 'Srinagar', 32, 60000),
(8, 'Anjali Sharma', 'anjali@gmail.com', 'Hyderabad', 23, 28000),
(9, 'Rohit Malhotra', 'rohit@gmail.com', 'Chennai', 29, 50000),
(10, 'Pooja Reddy', 'pooja@gmail.com', 'Kolkata', 25, 32000),
(11, 'Karan Patel', 'karan@gmail.com', 'Ahmedabad', 35, 75000),
(12, 'Simran Kaur', 'simran@gmail.com', 'Amritsar', 31, 65000),
(13, 'Aditya Joshi', 'aditya@gmail.com', 'Dehradun', 22, 25000),
(14, 'Meera Nair', 'meera@gmail.com', 'Kochi', 28, 42000),
(15, 'Sahil Khan', 'sahil@gmail.com', 'Srinagar', 26, 48000),
(16, 'Riya Kapoor', 'riya@gmail.com', 'Noida', 24, 33000),
(17, 'Manish Yadav', 'manish@gmail.com', 'Lucknow', 33, 58000),
(18, 'Divya Iyer', 'divya@gmail.com', 'Mysore', 27, 39000),
(19, 'Farhan Ahmed', 'farhan@gmail.com', 'Jammu', 30, 52000),
(20, 'Tanya Das', 'tanya@gmail.com', 'Bhopal', 29, 46000)

select * FROM EMPLOY 
ORDER BY AGE DESC        ---eldest to youngest

select * from employ 
where id = 19            -- seect by particular id


select * from employ 
where age > 25          -- age greater than 25

select * from employ     --- lowest to highest salary
order by salary 


select top 1 * from employ      --- highest salary
order by salary desc


select top 2 * from employ      ---top 2 highest salary
order by salary desc


select  * from employ      
where address = 'Ahmedabad' and salary > 50000      ---- logical and


select  * from employ      
where address = 'srinagar' or salary > 50000       ----logical or


select * from employ
where salary >30000 and salary<=50000

select * from employ
where salary between 30000 and 50000    ---- between specific range


select * from employ     --- name starting with
where name like '%a'

select * from employ     --- name ending with
where name like 'k%'


use ilsdb1
--groupby is mostly used with aggregate functions
/* Aggregate functions
1.sum
2.min
3.max
4.count
5.avg*/

select * from titanic

select address, count(*)   from employ    --- total no. of employ living at each address
group by  address


select max(salary) from employ      ---max salary

select avg(salary) from employ       --- avg salary

select min(salary) from employ   


use ilsdb1

select address ,count(*) from employ   -- group by bu adress where employees are more than 1
group by address
having count(*)>1


select avg(salary) from employ        -- average salary of a particular address
where address ='delhi'

select address,avg(salary) from employ    ---average salary more than 35000 on the basis of address
group by address 
having avg(salary)>35000

select address,sum(salary) from employ    ---total salary greater than 1 lakh on the basis of address
group by address 
having sum(salary)>100000


select address,count(*) as no_employ  
from employ
group by address
order by no_employ desc


select address,avg(salary) from employ    
group by address 
having avg(age)>27


use ilsdb1
--- FOREIGN KEY :

drop table employ

CREATE TABLE DEPARTMENT(DEPTID INT PRIMARY KEY,
DEPTNAME VARCHAR(30),
DEPTLOC VARCHAR(50))


CREATE TABLE EMPLOY(EMPID INT PRIMARY KEY,
EMPNAME VARCHAR(30),
SALARY int,
AGE INT,
DEPTID INT FOREIGN KEY(DEPTID)
REFERENCES DEPARTMENT (DEPTID))


INSERT INTO DEPARTMENT(DEPTID,DEPTNAME,DEPTLOC)
VALUES(100,'HR','SXR'),
(101,'IT','BLR'),
(102,'SALES','DEL')

INSERT INTO EMPLOY (EMPID, EMPNAME, SALARY, AGE, DEPTID)
VALUES
(1, 'ALI', 25000, 24, 100),
(2, 'AHMAD', 35000, 26, 101),
(3, 'SARA', 40000, 28, 102),
(4, 'ZARA', 30000, 25, 100),
(5, 'OMAR', 45000, 30, 101),
(6, 'AYAN', 28000, 23, 102),
(7, 'FATIMA', 50000, 32, 100),
(8, 'SAAD', 32000, 27, 101),
(9, 'NOOR', 38000, 29, 102),
(10, 'HAMZA', 42000, 31, 100),
(11, 'ARIF', 27000, 24, 101),
(12, 'HINA', 55000, 33, 102),
(13, 'IMRAN', 36000, 28, 100),
(14, 'AISHA', 48000, 30, 101),
(15, 'USMAN', 29000, 25, 102),
(16, 'MARYAM', 60000, 35, 100),
(17, 'BILAL', 33000, 26, 101),
(18, 'RIDA', 39000, 29, 102),
(19, 'KAMRAN', 52000, 34, 100),
(20, 'SAIMA', 31000, 27, 101),
(21, 'DANIYAL', 47000, 31, 102),
(22, 'ZAINAB', 26000, 23, 100),
(23, 'TARIQ', 58000, 36, 101),
(24, 'MEHAK', 34000, 28, 102),
(25, 'ADIL', 44000, 30, 100),
(26, 'IQRA', 37000, 27, 101),
(27, 'FAISAL', 62000, 38, 102),
(28, 'NIDA', 41000, 29, 100),
(29, 'REHAN', 49000, 32, 101),
(30, 'AMNA', 53000, 34, 102)

SELECT * FROM DEPARTMENT

SELECT * FROM EMPLOY


/* SUB_QUERY:A subquery is a query inside another query.
- First, SQL runs a query inside brackets ( ).
- It gets an answer.
- Then the outer query uses that answer to find the final result.*/


-- 1.TO FIND 2ND LARGEST SALARY
SELECT MAX(SALARY) FROM EMPLOY
WHERE SALARY < (SELECT MAX(SALARY) FROM EMPLOY)

--2.TO FIND 3RD LARGEST SALARY
SELECT MAX(SALARY) FROM EMPLOY
WHERE SALARY < (SELECT MAX(SALARY) FROM EMPLOY 
WHERE SALARY < (SELECT MAX(SALARY) FROM EMPLOY))

--3.TO FIND THE PARTICULAR DEPID OF A SPECIFIC NAME
SELECT * FROM EMPLOY
WHERE DEPTID = (SELECT DEPTID FROM EMPLOY
WHERE EMPNAME = 'ALI' )

--4.display salary whose salary is greater than the average salary of all employees
select * from employ where 
salary > (select avg(salary) from employ)

--5.display EMPLOYEES who EARN MORE THAN  average salary of THEIR OWN DEPARTMENT
SELECT * FROM EMPLOY E
WHERE SALARY >(SELECT AVG(SALARY)FROM EMPLOY
WHERE DEPTID = E.DEPTID)

---6.DISPLAY EMPLOY WHOSE SALARY IS GREATER THAN SALARY OF SARA.

SELECT * FROM EMPLOY
WHERE SALARY > (SELECT SALARY FROM EMPLOY 
WHERE EMPNAME = 'SARA')


--7.EMPLOYEES WORKING IN DEPARTMENT LOCATED IN BLR
SELECT * FROM EMPLOY
WHERE DEPTID =(SELECT DEPTID FROM DEPARTMENT
WHERE DEPTLOC = 'BLR')

--8. DISPLAY EMPLOYEES EARNING HIGHEST SALARY IN EACH DEPARTMENT
SELECT * FROM EMPLOY E
WHERE SALARY=(SELECT MAX(SALARY) FROM EMPLOY
WHERE DEPTID = E.DEPTID)

--9. DISPLAY EMPLOYEES WHOSE SALARY IS GREATER THAN THE AVG SALARY OF HR DEPT.
SELECT * FROM EMPLOY
WHERE SALARY >(SELECT AVG(SALARY) FROM EMPLOY
WHERE DEPTID = (SELECT DEPTID  FROM  DEPARTMENT 
WHERE DEPTNAME = 'HR'))

--10. DISPLAY EMPLOYEES WHO EARN MORE THAN ONE EMPLOY WORKING IN IT DEPT
SELECT * FROM EMPLOY
WHERE SALARY > ANY  (SELECT SALARY FROM EMPLOY
WHERE DEPTID = (SELECT DEPTID FROM DEPARTMENT
WHERE DEPTNAME = 'IT'))


--11. EMPLOYEE WHOSE SALARY IS > THAN ALL EMPLOYEES WORKING IN HR DEPT
SELECT * FROM EMPLOY
WHERE SALARY > ALL (SELECT SALARY FROM EMPLOY
WHERE DEPTID = (SELECT DEPTID FROM DEPARTMENT
WHERE DEPTNAME = 'HR'))

--12.DISPLAY SECOND HIGHEST PAID EMPLOY IN EACH DEPT

SELECT * FROM EMPLOY E
WHERE SALARY = (
SELECT MAX(SALARY) FROM EMPLOY
WHERE DEPTID = E.DEPTID AND SALARY <(SELECT MAX(SALARY) FROM EMPLOY
WHERE DEPTID = E.DEPTID)
)

-- 13. EMPLOYEE WHO EAEN MORE THAN AVG SALARY OF EVERY DEPT
SELECT * FROM EMPLOY E
WHERE SALARY >(SELECT AVG(SALARY) FROM EMPLOY
WHERE DEPTID = E.DEPTID)

--14. FIND EMPOYEES WHO EARNS LESS THAN THE SALARY OF EVERY EMPLOY OLDER THAN 25

SELECT * FROM EMPLOY
WHERE SALARY < ALL  (SELECT SALARY FROM EMPLOY
WHERE AGE > 25)

-- 15.TO FIND 3RD LARGEST SALARY
SELECT MAX(SALARY) FROM EMPLOY
WHERE SALARY < (SELECT MAX(SALARY) FROM EMPLOY 
WHERE SALARY < (SELECT MAX(SALARY) FROM EMPLOY))

-- 16. EMPLOY WHO WORKS IN DEPT HAVING MORE THAN 2 EMPLOYEES
SELECT * FROM EMPLOY
WHERE DEPTID IN (SELECT DEPTID FROM EMPLOY 
GROUP BY DEPTID HAVING COUNT(*)>2)

use ilsdb1 

--17.Find employees whose salary is equal to the second-highest salary in their department.
SELECT * FROM EMPLOY E
WHERE SALARY = (SELECT MAX(SALARY) FROM EMPLOY WHERE DEPTID = E.DEPTID
AND SALARY < (SELECT MAX(SALARY)FROM EMPLOY
WHERE DEPTID = E.DEPTID))

--18.Find employees whose salary is higher than the average salary of every other department.
SELECT * FROM EMPLOY E
WHERE SALARY > all(SELECT AVG(SALARY) FROM EMPLOY
WHERE DEPTID = E. DEPTID)

--19. Find departments that have no employees earning less than ₹20,000
SELECT * FROM DEPARTMENT D
WHERE NOT EXISTS (SELECT * FROM EMPLOY E
 WHERE E.DEPTID = D.DEPTID
 AND E.SALARY < 20000)

--20. Find departments that have no employees earning above ₹50,000.
SELECT * FROM DEPARTMENT D
WHERE NOT EXISTS (SELECT * FROM EMPLOY E
WHERE E.DEPTID = D.DEPTID
AND E.SALARY > 50000)

--21.Find employees earning more than every employee in department 100.
SELECT * FROM EMPLOY
WHERE SALARY > ALL( SELECT SALARY FROM EMPLOY
WHERE DEPTID = 100)

--22.Find employees whose salary is between the company's minimum and average salary.

SELECT * FROM EMPLOY E
WHERE SALARY BETWEEN (SELECT MIN(SALARY) FROM EMPLOY)
 AND 
 (SELECT AVG(SALARY)FROM EMPLOY) 

--23. Find departments whose average salary is greater than the overall average salary.
SELECT * FROM DEPARTMENT D
WHERE D.DEPTID IN
(SELECT E.DEPTID FROM EMPLOY E
  GROUP BY E.DEPTID
 HAVING AVG(E.SALARY) >
    (SELECT AVG(SALARY) FROM EMPLOY)
)

/*Find employees whose salary is greater than the average salary of their own department, 
but only if their department's average salary is greater than the company's overall average salary.*/

SELECT *
FROM employ e
WHERE e.salary > (SELECT AVG(salary) FROM employ
WHERE deptid = e.deptid
)
AND (SELECT AVG(salary)FROM employ
    WHERE deptid = e.deptid) > (SELECT AVG(salary)FROM employ)

 /*JOIN : MEANS COMBINING TWO OR MORE TABLES USING COMMOM COLUMNS/RETREIVING DATA FROM MORE THAN ONE DIIFFERENT TABLES
 TYPES OF JOINS:
 1:INNER JOIN: RETURNS DATA THAT ARE SAME IN BOTH TABLES
 2.LEFT JOIN: RETURNS EVERYTHING FROM LEFT SIDE OF TABLE AND MATCHES RECORD FROM RIGHT TABLE
 3. RIGHT JOIN :RETURNS EVERYTHING FROM RIGHT SIDE OF TABLE AND MATCHES RECORD FROM LEFT TABLE
 4.FULL OUTER JOIN : RETURNS EVERYTHING FROM BOTH TABLES WHETHER MATCHES OR NOT*/


 -- DISPLAY EMPLOY NAME ALONG WITH THEIR DEPTNAME --->INNER JOIN
 SELECT E.EMPNAME,D.DEPTNAME FROM EMPLOY E  INNER JOIN DEPARTMENT D
 ON E.DEPTID = D.DEPTID


 INSERT INTO EMPLOY(EMPID,EMPNAME,SALARY,AGE,DEPTID)
 VALUES(33,'ANABIA',10000,22,100),
 (34,'MAHIRA',20000,25,100)

 SELECT * FROM EMPLOY
  SELECT * FROM DEPARTMENT

 -- DISPLAY ALL DEPARTMENTS ,INCLUDING EMPLOYEES WHO DO NOT BELONG TO ANY DEPARTMENT  -->LEFT JOIN
 SELECT  E.EMPNAME,D.DEPTNAME FROM EMPLOY E LEFT JOIN DEPARTMENT D
 ON D.DEPTID = E.DEPTID

 INSERT INTO DEPARTMENT (DEPTID,DEPTNAME,DEPTLOC)
 VALUES(103,'ARTS','DEL'),
 (104,'LAW','SXR')
 
 --DISPLAY ALL DEPARTMENTS, INCLUDING DEPARTMENTS THAT HAVE NO EMPLOYEES  --> RIGHT JOIN
 
 SELECT  E.EMPNAME,D.DEPTNAME FROM EMPLOY E RIGHT JOIN DEPARTMENT D
 ON D.DEPTID = E.DEPTID

 --DISPALY ALL THE EMPLOYEES AND ALL THE DIPARTMENTS --> FULL OUTER JOIN

 SELECT  E.EMPNAME,D.DEPTNAME FROM EMPLOY E FULL OUTER JOIN DEPARTMENT D
 ON D.DEPTID = E.DEPTID
 

 --DISPALY EMPLOYEES WHO WORKS IN IT DEPARTMENT
 SELECT *  FROM EMPLOY E JOIN DEPARTMENT D
 ON E.DEPTID = D.DEPTID
  WHERE DEPTNAME = 'IT'


   -- DISPLAY EMPLOY NAMES AND DEPARTMENTS NAMES WHERE SALARY IS > 35K
   SELECT E.EMPNAME, D.DEPTNAME FROM EMPLOY E JOIN DEPARTMENT D
   ON E.DEPTID = D.DEPTID 
   WHERE SALARY > 35000

   -- FIND EMPLOYEES WHO DID NOT BELONG TO ANY DEPART,MENT
   SELECT E.EMPID,E.EMPNAME,D.DEPTNAME FROM EMPLOY E LEFT JOIN DEPARTMENT D
   ON E.DEPTID = D.DEPTID
   WHERE D.DEPTNAME IS NULL

   -- FIND DEPARTMENTS THAT HAVE NO EMPLOYEES
   SELECT E.EMPNAME,D.DEPTNAME FROM EMPLOY E RIGHT JOIN DEPARTMENT D
   ON E.DEPTID = D.DEPTID
   WHERE E.EMPNAME IS NULL

   -- DISPLAY NUMBER OF EMPLOYEES IN ECAH DEPARTMENT
   SELECT D.DEPTNAME,COUNT(E.EMPID) AS TOTAL_EMPLOYEES FROM EMPLOY E JOIN DEPARTMENT D
   ON E.DEPTID = D.DEPTID
   GROUP BY D.DEPTNAME 
    
-- DISPLAY DEPTNAME AND HIGHEST SALARY IN EACH DEPATMENT
SELECT D.DEPTNAME,MAX(E.SALARY) AS HIGHEST_SALARY  FROM EMPLOY E JOIN DEPARTMENT D
   ON E.DEPTID = D.DEPTID
   GROUP BY D.DEPTNAME

--Q1. Find employees whose salary is greater than the overall average salary. Display employee name, salary and department name.

select E.EMPNAME,E.SALARY,D.DEPTNAME FROM EMPLOY E JOIN DEPARTMENT D
ON E.DEPTID = D.DEPTID WHERE
E.SALARY > (SELECT AVG(SALARY) FROM EMPLOY)

--Find employees who earn more than the average salary of their own department. Display employee name, salary and department name.

select E.EMPNAME,E.SALARY,D.DEPTNAME FROM EMPLOY E JOIN DEPARTMENT D
ON E.DEPTID = D.DEPTID WHERE
E.SALARY > (SELECT AVG(SALARY) FROM EMPLOY E1
WHERE E1.DEPTID = E.DEPTID)

--Find departments whose average salary is greater than the overall average salary. Display department name and average salary.

SELECT d.depTname,AVG(e.salary) AS AverageSalarY FROM employ e JOIN department d
    ON E.DEPTID = D.DEPTID 
GROUP BY d.deptid, d.deptname
HAVING AVG(e.salary) > (
    SELECT AVG(salary)
    FROM employ
)

--Display employee name, SALARY, department name and location for employees whose SALARY is greater than the second-highest distinct age in their own department.
SELECT E.EMPNAME,E.SALARY,D.DEPTNAME,D.DEPTLOC FROM EMPLOY E JOIN DEPARTMENT D
ON E.DEPTID = D.DEPTID
WHERE E. SALARY = (SELECT MAX(E2.SALARY) FROM EMPLOY E2
WHERE E.DEPTID = E2.DEPTID
AND E2.SALARY < (SELECT MAX(E3.SALARY)FROM EMPLOY E3
WHERE E3.DEPTID = E.DEPTID))

/*-Display employee name, department name and location for employees who belong to departments whose employee count is greater than the employee 
count of the department located in BLR.*/

SELECT E.EMPNAME,D.DEPTNAME,D.DEPTLOC FROM EMPLOY E JOIN DEPARTMENT D
ON E.DEPTID = D.DEPTID WHERE E. DEPTID IN 
(SELECT DEPTID FROM EMPLOY 
GROUP BY DEPTID 
HAVING COUNT(*) > (SELECT COUNT(*) FROM EMPLOY 
WHERE DEPTID IN (SELECT DEPTID FROM DEPARTMENT
WHERE DEPTLOC = 'BLR')))


/*windows function:A Window Function is a function in SQL Server that performs calculations on a group
of rows without combining them into one row.

Function	Easiest meaning
ROW_NUMBER()	Gives each row a unique number.
RANK()	Gives ranks; same values get the same rank, with gaps.
DENSE_RANK()	Gives ranks; same values get the same rank, without gaps.
SUM()	Calculates total.
AVG()	Calculates average.
MIN()	Finds the smallest value.
MAX()	Finds the largest value.
COUNT()	Counts rows.
LAG()	Gets the previous row's value.
LEAD()	Gets the next row's value.

PARTITION BY divides rows into separate groups for calculation.
Difference between GROUP BY and Window Functions
GROUP BY	                                      Window Function
Combines rows into groups.	                     Keeps individual rows visible.
Usually reduces the number of rows.	             Usually keeps the same number of rows.
Used for summary reports.	                     Used for detailed calculations.*/

--avg salary of employ based on department
 select empname, salary , avg(salary) over (partition by deptid)
 as avg_sal from employ
 
--expenditure of particular department
 select empname, salary , sum(salary) over (partition by deptid)
 as sum_sal from employ

 --avg and expenditure of employ based on particular deptarment
 select empname, salary , avg(salary) over (partition by deptid)
 as avg_sal,
 sum(salary) over (partition by deptid)
 as sum_sal from employ
 

 --Q1. ROW_NUMBER()

--Display all employees with their names, salaries and a unique row number according to salary (highest to lowest).

select empname,salary, row_number() over (partition by deptid
order by salary desc)as rn
from employ

--Display employee names, salaries and their ranks according to salary (highest to lowest).
select empname,salary, rank() over (partition by deptid
order by salary desc)as rk from employ

--dense rank
--Display employee names, salaries and dense ranks according to salary (highest to lowest).

select empname,salary, dense_rank() over (partition by deptid
order by salary desc)as dn_rk from employ

--Display every employee's name, salary and the total salary of all employees.
select empname, sum(salary) over (partition by deptid)
as total_sal from employ

--Display employee names, department IDs, salaries and the average salary of their respective departments.
select empname,deptid,salary ,avg(salary) over (partition by deptid)
as avg_sal from employ


--Give each employee a row number separately within their department, ordered by highest salary.

select empname,salary,row_number() over (partition by deptid
order by salary desc) as rn from employ

--Display every employee's salary along with the highest salary in their department.
select empname,salary,max(salary) over (partition by deptid
order by salary desc) from employ

--Display each employee's name and the total number of employees working in their department.

select empname,salary,count(*) over (partition by deptid) as total_emp from employ


--Find the top 2 highest-paid employees in each department.
with emp_rank as(
select empname,deptid,salary,dense_rank() over (partition by deptid 
order by salary desc) as top_sal from employ)
select * from emp_rank
where top_sal <=2

--lage gives previous vale
select empid,empname, deptid,salary,
lag(salary,1) over (partition by deptid order by salary desc) as previous_sal
from employ

--lead give up forward balue
select empid,empname, deptid,salary,
lead(salary,1) over (partition by deptid order by salary desc) as next_sal
from employ



--A CTE is a temporary result (like a temporary table) that we create inside a SQL query to make 
--complex queries easier to read and understand.
/* symtax
WITH CTE_NAME AS
(
    SELECT column1, column2
    FROM table_name
)
SELECT *
FROM CTE_NAME;*/

with allnext as(
select empid,empname, deptid,salary,
lead(salary,1) over (partition by deptid order by salary desc) as next_sal
from employ
)
select * from allnext


with id1employ as
(

select * from employ
where empid = 1

)
select * from id1employ

--view:A VIEW is a virtual table created using a SQL query.
--It displays selected data from one or more tables without storing the actual data separately.

CREATE VIEW secondlar AS
SELECT MAX(salary) AS secondlargest
FROM employ
WHERE salary < (SELECT MAX(salary) FROM employ)




select * from secondlar

create view diifrence as
select empname , salary, deptid,
avg(salary) over(partition by deptid) as avg_sal,
salary -AVG(salary) over(partition by deptid) as diffrence
from employ




select * from diifrence


create view high as
select e.empname, e.salary,d.deptname from employ e join department d
on e.Deptid = d.Deptid
where e.Deptid = (

select top 1 Deptid
from employ
group by Deptid
order by AVG(salary) desc

)


select * from high








use ilsdb1
select * from employ
--stored procedure:A stored procedure is a precompiled SQL code that can be saved and reused.
--same as function in python
create procedure insertdata
@id int,
@name varchar(30),
@salary int,
@age int,
@deptid int
as begin
insert into employ(empid,empname,salary,age,deptid)
values(@id,@name,@salary,@age,@deptid)
end

insertdata 35,'hoor',10000,22,100


create procedure updatedata
@id int,
@name varchar(30),
@salary int,
@age int,
@deptid int
as begin
update employ
set empname =@name,salary = @salary
where empid = @id

end


updatedata @id=1,@name='qurat',@salary=50000,@age=21,@deptid= 100

select * from employ

/*system stored procedure:it is a pre-built sql command provided by micresoft to help us manage and get 
--information about database

A. Database-related commands
Command	Use in easy words*/
1. sp_databases	--:Shows all available databases.
2. sp_helpdb	--Shows information about databases.
3. sp_helpdb 'ilsdb1'	--Shows details of a particular database.
4. sp_renamedb    ---Renames a database (deprecated; use ALTER DATABASE instead).


--B. Table-related commands
--Command	Use
1.sp_tables	--Shows tables available in the database.
2.sp_help	--Shows information about a table or database object.
3.sp_columns'employ'--Shows column details of a table.
4.sp_table_privileges'employ' --	Shows table permissions.
5.sp_pkeys'employ'	--Shows primary key information.
6.sp_fkeys'employ'	--Shows foreign key information.

--C. Login and user-related commands
Command	Use
1.sp_helpuser	---Shows database users.
2.sp_helplogins	--Shows login information.
3.sp_who	--Shows users and their current sessions.
4.sp_who2	--Shows more detailed session information.

--D. Stored procedure-related commands
Command	Use
1.sp_helptext	--Displays the code of a stored procedure, view, or function.
2.sp_stored_procedures	--Lists stored procedures.
3.sp_help	--Shows information about a stored procedure.

--E. Other useful system procedures
--Command	Use
1.sp_spaceused	--Shows database or table storage space.
2.sp_lock	--Shows lock information.
3.sp_monitor	---Shows SQL Server statistics.
4.sp_configure	--Shows or changes server configuration options.
5.sp_helpconstraint	--Shows constraints of a table.