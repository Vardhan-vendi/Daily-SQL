use labtasks;

-- 24/ 12/ 2026
-- *********************


# display the employee earning more sal then their managers using subQueries
select * from emp where job = "manager";

# display the employee who earn greater than dept avg salary and less than overall company average salary.


explain analyze
select * from (
select *, avg(sal) over(partition by deptno) as deptAvgSal ,avg(sal) over() as compAvgSal from emp  
) as result 
where sal > deptAvgSal and sal < compAvgSal ;


select * from emp e where 
			sal > (select avg(sal) as deptAvg from emp d where e.deptno =d.deptno) and 
            sal < (select avg(sal) as compAvg from emp);

with comAvg as (
	select avg(sal) as compAvg from  emp
),
deptAvg as (
	select deptno, avg(sal) as deptAvg from emp group by deptno
)

select * from emp e where
		sal < (select compAvg from comAvg) 
				and
		exists (select 1 from deptAvg d where e.deptno = d.deptno and e.sal > d.deptAvg);





-- LEVEL - 1 : SELECT
-- 1. Display all columns from the employee table.
	SELECT * FROM employee ;
	
-- 2. Display only employee names.
SELECT employee_name FROM employee;

-- 3. Display employee ID, employee name and salary.
SELECT employee_id ,employee_name ,salary FROM employee;

-- 4. Display employee name and email.
SELECT employee_name,email FROM employee;

-- 5. Display employee name, gender and city.
select employee_name,gender,city from employee;

-- 6. Display employee name and job role.
select employee_name,job_role from employee; 

-- 7. Display all columns from the department table.
select * from department ;

-- 8. Display department name and location.
select department_name,location from department;

-- 9. Display employee name and salary using column aliases.
select employee_name as emp_name ,salary as emp_sal from employee;

-- 10. Display employee name as `Employee_Name` and salary as `Monthly_Salary`.
select employee_name as Employee_Name, salary as Monthly_Salary from employee;

-- 11. Display employee ID, name, department ID and hire date.
select employee_id,employee_name,department_id,hire_date from employee;
-- 12. Retrieve only the first 10 employee records.
select * from employee limit 10;
-- 13. Display employee names without displaying their IDs.
select employee_name from employee;
-- 14. Display all employee records in their original table retrieval order.
select * from employee;
-- 15. Write a query to retrieve only the columns required for an employee contact list.

select employee_name,email from employee;
-- ------------------------------------------
SELECT
    employee_name AS details,
    email AS `emp details`
FROM employee;



-- Can we use a column alias in the WHERE clause? Why?
-- No, because before selection , it evaluates the where condition, it takes original col names only.

-- Can we use a column alias in GROUP BY?




-- Can we use a column alias in ORDER BY?



-- What happens if two columns have the same alias?



-- Can we assign an alias to an expression such as salary * 12?



-- What is the difference between SELECT * and SELECT employee.*?



-- Can we use SELECT without FROM in MySQL?



-- What is the output of SELECT 10 + 20 AS result?



-- What happens if we select a column that doesn't exist?



-- Can we retrieve the same column multiple times with different aliases?

SELECT * FROM dept;
select e.* ,d.* 
from emp e join dept d 
on e.deptno = d.deptno 
where e.deptno= (select deptno FROM dept WHERE deptno = 10);


select * from emp where deptno = (SELECT deptno from emp where ename = "smith");

#employee 
select *  from emp;
# department 
select * from dept;
# 1. Display the details of employees who earn a salary greater than the average salary of all employees using a Subquery.

-- employees sal greater than the total table average sal--> sub query
select * 
from emp 
where sal > (select avg(sal) from emp);

-- employee sal greater than the their department avg sal
select * 
from emp as e1
where sal > (select avg(sal) from emp as e2 where e2.deptno = e1.deptno );


# 2. Display the details of employees who earn the highest salary in each department using a Subquery.
select * 
from emp as e1
where sal = (select max(sal) from emp as e2 where e2.deptno = e1.deptno );

# 1. List the names and department numbers of all employees whose departments are located in 'NEW YORK' or 'CHICAGO'.
select * from emp;

# 2. Write a query using a subquery to find the second highest salary in the EMP table.



use labtasks;
select * from emp;
Select * from dept;

# 1. Display the details of employees who earn a salary less than the average salary of employees working in department number 20 using a Subquery.
	select * from emp where sal <
    (select avg(sal) from emp where deptno = 20);

# 2. Display the names and salaries of employees who earn the same salary as at least one other employee using a Subquery.
	select ename,sal 
    from emp e1 where exists
    (select 1 from emp e2 where e1.sal = e2.sal and e1.empno != e2.empno);

	select ename ,sal 
	from emp where sal in (select sal from emp  group by sal having count(sal)>1);
    
    

# 1. Display department names and locations that have more than 3 employees.
	
	select dname ,loc from dept d where exists (select 1 from emp e where e.deptno = d.deptno group by e.deptno having count(*) > 3);
    select dname,loc from dept d where (select count(*) from emp e where d.deptno = e.deptno) >3;

# 2. List department names that currently have zero employees assigned.
	select deptno,dname from dept d where not exists(select 1 from emp e where e.deptno = d.deptno);



# 1. Display employee names, their department names, and locations using an INNER JOIN.
		select e.ename,d.dname,d.loc
        from emp e join dept d 
        on d.deptno = e.deptno;


# 2. Display department names and locations of departments where the average employee salary is greater than 30,000 using a subquery.
	select dname,loc from dept where deptno in 
	 (select deptno from emp group by deptno having avg(sal)>3000); 

	 select * from emp;
select * from dept;



-- 1. Display employees whose department name is ACCOUNTING and salary is greater than 1500.
		select *
        from emp as e join dept as d
        -- on e.deptno = d.deptno
			using(deptno)
        where d.dname = 'accounting' and e.sal> 1500;

-- 2. Display employees whose department name contains the letter A.
		select e.ename ,d.dname 
        from emp e join dept d
				using(deptno)
			where d.dname like '%A%';
		
        select e.ename ,d.dname 
        from emp e join dept d
				using(deptno)
			where d.dname like 'A%';

-- 3. Display all departments, including those with no employees
	select d.deptno,d.dname,e.ename
    from dept d left join emp e
		using(deptno);

-- 4. Count employees in each department, including departments with no employees.
		select deptno,count(e.empno) as total_employees 
        from dept d left join emp e
			using(deptno)
		group by d.deptno;

use labtasks;
select * from emp;
select * from dept;


-- 1.Find employees who work in the same department as their managers.
	select e.ename,d.deptno
    from emp e
    join dept d
	on e.deptno = d.deptno
    where d.deptno in (select deptno from emp where job ='manager');
    
    -- self join
    
    select *
    from emp e join emp m
    on e.mgr = m.deptno ;
   
	
-- 2.Display employee name and manager name, including employees who don't have managers.

-- 3.Find managers who manage more than one employee.

-- 4.Display employee and manager details in descending order of employee salary.


use labtasks;
select  * from emp;

-- 1.Calculate the average salary of all employees.
	select avg(sal) from emp;

-- 2.Find the average salary of employees whose job is MANAGER.
	select avg(sal) from emp where job = 'manager';

-- 3.Find the highest salary among SALESMAN employees.
	select max(sal) from emp where job = 'salesman';

-- 4.Find the minimum salary for each department and job combination.
select deptno,job, sal from emp order by deptno;
select deptno,job ,min(sal) from emp group by deptno,job order by deptno;

-- 5.Display managers who manage more than 2 employees.

select mgr from emp group by mgr  having count(*) > 2;

-- 6.Display jobs whose average salary is greater than 1500
	select job,avg(sal) from emp group by job having avg(sal)> 1500;
	

	use labtasks;

select * from emp;
select * from dept;


-- 1. Display department name, employee name and salary, ordered by department name.
		select d.dname,e.ename,e.sal
        from emp e inner join dept d
			on e.deptno = d.deptno 
            order by dname;

-- 2. Display department name and the highest-paid employee in each department.
		select d.dname, max(e.sal)
        from emp e join dept d
			using(deptno)
		group by d.dname ;
        

-- 3. Display department name and the lowest-paid employee in each department.
		select d.dname, min(e.sal)
        from emp e join dept d
			using(deptno)
		group by e.deptno ;

-- 4. Display department name and employees earning more than their department's average salary.
	select d.dname ,avg(e.sal) as a
	from emp e join dept d
		using(deptno)
	group by d.dname having sal > a;


-- 5. Display employee name, employee salary and manager salary.

-- 6. Display employees who report to BLAKE.


-- use vcube

Select * from employee;


-- 1. Find the maximum salary of employees.
	select max(salary) from employee;

-- 2. Find the minimum salary of employees.
	select min(salary) from employee;
-- 3. Find the average salary of employees whose job is MANAGER.
	select avg(salary) from employee where job_role= 'hr manager';

-- 4. Find the highest salary among SALESMAN employees.
	select max(salary) from employee where job_role= 'hr manager';

-- 5. Find the total commission in each department.

-- 6. Display departments having more than 3 employees.

use vcube;

-- # LEVEL 2: COMPARISON OPERATORS (20 QUESTIONS)

-- **Operators:** `=`, `!=`, `<>`, `>`, `<`, `>=`, `<=`

select * from employee;

-- 16. Find employees earning more than 80000.
  select * from employee where salary >80000; 
  
-- 17. Find employees earning less than 50000.
	select * from employee where salary <50000;
	
-- 18. Find employees earning exactly 95000.
	select * from employee where salary = 95000;
    
-- 19. Find employees whose salary is not equal to 60000.
	select * from employee where salary = 60000;
	select * from employee where salary != 60000;
    
-- 20. Find employees whose salary is greater than or equal to 75000.
	select * from employee where salary >= 75000;
    select count(1) from employee where salary >= 75000;
    
    
-- 21. Find employees whose salary is less than or equal to 55000.
	select * from employee where salary <= 55000;

-- 22. Find employees belonging to department 102.
	select * from employee where department_id = 102;
    
-- 23. Find employees who do not belong to department 101.
select * from employee where department_id != 101;

-- 24. Find employees hired after 1 January 2022.
	select * from employee where hire_date >'2022-01-01'; -- dates are to be given in quotes other wise it treats as  expression
    
-- 25. Find employees hired before 1 January 2020.
	select * from employee where hire_date < '2020-01-01';

-- 26. Find employees whose gender is Male.
	select * from employee where gender = 'Male';

-- 27. Find employees whose gender is not Female.
	select * from employee where gender != 'female';

-- 28. Find employees whose city is Hyderabad.
	select * from employee where city = 'Hyderabad';

-- 29. Find employees whose city is not Mumbai.
	select * from employee where city != 'mumbai';

-- 30. Find employees whose job role is Java Developer.
	select * from employee where job_role = 'Java developer';

-- 31. Find employees earning exactly the same salary as 95000.
	select * from employee where salary = 95000;

-- 32. Find employees earning more than 100000.
	select * from employee where salary > 100000;
	
-- 33. Find employees whose department ID is greater than 102.
	select * from employee where department_id > 102;
    
-- 34. Find employees whose hire date is on or after 1 January 2021.
	select * from employee where hire_date >= '2021-01-01';


select * from emp;
select * from dept;

-- 1.Display the total salary of employees whose salary is greater than 3000, grouped by department using ROLLUP.
   select deptno,sum(sal) as total_salary from emp group by deptno with rollup having total_salary > 3000;


-- 2.Display the maximum salary grouped by department and job using ROLLUP.
	select deptno,job,max(sal) from emp group by deptno,job with rollup;
	

-- 3.Display the average salary by department using ROLLUP for employees whose names end with 'a'.
	select deptno ,avg(sal) from emp where ename like 'a%' group by deptno with rollup;


-- 4.Display only the department subtotal and grand total rows produced by ROLLUP(deptno, job).
	select deptno,job,count(*) from emp group by deptno,job with rollup having grouping (deptno,job) in (1,3); 

	use labtasks;

select * from emp;
select * from dept;

-- 1. Display employees working in DALLAS.
	select * from emp where deptno = (select deptno from dept where loc= 'dallas');
    

-- 2. Display employees whose department name is ACCOUNTING.
   select * from emp where deptno = (select deptno from dept where dname = 'ACCOUNTING');

-- 3. Display all departments, including departments that have no employees.
	SELECT * from emp right join dept on emp.deptno = dept.deptno; 

-- 4. Display employee names and their manager names.
	
-- 5. Display employee name, manager name and employee salary.

-- 6. Display employees who earn more than their managers.
	select  

-- 7. Display employees working under KING.
	select ename from emp 

-- 8. Count employees in each department and display department names.
select dept.dname, count(*) from emp inner join dept on emp.deptno = dept.deptno group by emp.deptno;

use labtasks;
-- display second highest salary from employee in each department

select ename,max(sal)
from emp e1 where e1.deptno = e2.deptno and sal < max(sal);

select ename,max(sal) from emp e1
join 
(select deptno,max(sal) from emp e2 where  e1.deptno = e2.deptno ) as max_table
on e1.deptno = max_table.deptno and e1.sal < max_table.max(sal);

-- 22-12-2026		
        
# 1. Rank all employees by sal descending using RANK(), allowing gaps when salaries tie.
		select * ,rank() over(order by sal desc) from emp;

# 2. Within each department, show each employee's hiredate alongside the hiredate of the next person hired in that same department using LEAD().      
     
     select empno,ename,hiredate,lead(hiredate) over(partition by deptno rows between unbounded preceding  and unbounded following) as next_hired_date  from emp;
     
	-- 23-12-2026
#  1. Display each employee's name, salary, the highest salary in their department, and the lowest salary in their department on the same row.
		select ename,sal,deptno,max(sal) over(partition by deptno) as max_sal,min(sal) over(partition by deptno) as min_sal from emp;
        
		select ename,sal,deptno,lag(sal) over(partition by deptno order by sal desc rows between  unbounded preceding  and unbounded following) as max_sal ,
        lead(sal) over(partition by deptno order by sal desc rows between  unbounded preceding  and unbounded following) as min_sal from emp;
	

# 2. Assign a unique sequential number (1, 2, 3...) to every employee ordered by their hire date from oldest to newest
		select * ,row_number() over(order by hiredate)-1 as hire_order from emp;
        
        
 # create a procedure to print area of rectangle with taking 2 params
       
call areaRect(10,20);
call areaRect(1,20);
        