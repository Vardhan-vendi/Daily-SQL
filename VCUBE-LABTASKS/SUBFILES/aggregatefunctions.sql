-- use labtasks
Select * from emp;

-- 1. Find the maximum salary of employees.
	select max(sal) from emp;

-- 2. Find the minimum salary of employees.
	select min(sal) from emp;
-- 3. Find the average salary of employees whose job is MANAGER.
	select avg(sal) from emp where job= 'manager';

-- 4. Find the highest salary among SALESMAN employees.
	select max(sal) from emp where job= 'salesman';

-- 5. Count how many employees have a commission.

	select count(*) from emp where comm is not null;

-- 6. Find the total commission in each department.
	select deptno,sum(comm) from emp group by deptno;

-- 7. Display departments having more than 3 employees.
select deptno,count(*) as count from emp group by deptno having count > 3 ; 