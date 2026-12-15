use inner_join;


 -- displaying existing tables
SELECT * FROM department;
SELECT * FROM employee;
SELECT * FROM project;
SELECT * FROM employee_project;

-- syntax of basic inner join
-- select columns from table1 inner join table2 on table1.<common column> = table2.<common column> ;
-- evaluation process :
	-- from - join - on - where - group by - having - select -distinct - order by - limit
-- inner join is same as join ( inner is optional)

-- displaying the inner joining all tables
select *
from employee
inner join department 
on employee.department_id = department.department_id;
-- using(common_col) allows us not display the common columns multiple times

select *
from employee
inner join department using(department_id);



-- Level 1 – Joining 2 tables (1–20)
-- Focus: Employee + Department.

-- 1	Display employee name and their department name.
		select employee_name, department_name from employee as e inner join department as d on e.department_id = d.department_id;
        
-- 2	Display employee ID, employee name, and department ID.
		select e.employee_id ,e.employee_name,e.department_id from employee e inner join department d on e.department_id = d.department_id;
        
-- 3	Display employee name and department location.
		select e.employee_name,d.location from employee e inner join department d using(department_id); 

-- 4	Display all employees who belong to the IT department.
			select e.employee_name,d.department_name 
			from employee e inner join department d 
			on e.department_id= d.department_id 
			where d.department_name = 'IT' ;
        
-- 5	Display employees working in the HR department.
		select e.employee_name,d.department_name 
        from employee e inner join department d
        on e.department_id = d.department_id
        where d.department_name like '%HR%';

-- 6	Display employee name, salary, and department name.
		select e.employee_name,e.salary,d.department_name 
        from employee e inner join department d
		on e.department_id = d.department_id;
        
-- 7	Display employees earning more than 60,000 along with their department names.
		select e.employee_name ,e.salary,d.department_name 
        from employee e inner join department d
         on e.department_id = d.department_id 
         where e.salary > 60000;

-- 8	Display employees working in Hyderabad.
		select e.employee_name ,d.department_id
        from employee e inner join department d
         on e.department_id = d.department_id
         where d.location = 'Hyderabad';
         
	
-- 9	Display employee names and department names in alphabetical order of employee names.
		select e.employee_name ,d.department_name 
        from employee e join department d 
         on e.department_id = d.department_id
         order by e.employee_name ;
        
-- 10	Display employees earning between 40,000 and 80,000 along with department names.
		select e.employee_name,e.salary, d.department_name
        from employee e join department d 
         on e.department_id = d.department_id
         and e.salary between 40000 and 80000;

-- 11	Display employees who joined after 2022 along with their department names.
		select e.employee_name ,d.department_name , year(e.joining_date)
        from employee e join department d
         on e.department_id = d.department_id
         where year(e.joining_date) > 2022;

-- 12	Display employees whose department is either IT or Finance.
		select e.employee_name ,d.department_name
        from employee e join department d
         on e.department_id = d.department_id
         where d.department_name = 'IT' or  d.department_name = 'Finance';
        
-- 13	Display employee name, job role, and department name.
		select e.employee_name,e.job_role,d.department_name
         from employee e join department d
         on e.department_id = d.department_id;

-- 14	Display employees whose salary is greater than 50,000 and who belong to IT.
		select e.employee_name,e.salary,d.department_name
         from employee e join department d
         on e.department_id = d.department_id
         where e.salary > 50000 and d.department_name = 'IT';

-- 15	Display employees who work in departments located in Chennai.
		select e.employee_name,d.department_name,d.location
         from employee e join department d
         on e.department_id = d.department_id
         where d.location = 'Chennai';

-- 16	Display employee names and department names, sorted by department name.
		select e.employee_name,d.department_name
         from employee e join department d
         on e.department_id = d.department_id
        order by d.department_name;

-- 17	Display the distinct department names that have employees.
		select distinct d.department_name
         from employee e join department d
         on e.department_id = d.department_id;

-- 18	Display employees whose names start with 'A' and their department names.
		
		select e.employee_name,d.department_name
         from employee e join department d
         on e.department_id = d.department_id
         where e.employee_name like 'A%';


-- 19	Display employees whose department name contains the letter 'a'.
		select e.employee_name,d.department_name
         from employee e join department d
         on e.department_id = d.department_id
         where d.department_name like '%a%';

-- 20	Display employee name, salary, department name, and location for employees earning the highest salaries first.
		select e.employee_name,e.salary,d.department_name,d.location
        from employee e join department d
         on e.department_id = d.department_id
         order by e.salary desc;
-- -------------------------------------------------------------------------------------------------------------------

-- Level 2 – Joining 3 tables (21–40)
-- Focus: Employee + Department + Project.
		select * from employee;
        select * from department;
        select * from project;
-- No.	Question
-- 21	Display employee name, department name, and project name.
		select e.employee_name,d.department_name,p.project_name
        from employee e join department d 
        on e.department_id = d.department_id
        join project p 
        on d.department_id = p.department_id;
       -- --------------------- 
       
        SELECT *
		FROM employee e
		JOIN department d
			ON e.department_id = d.department_id
		JOIN employee_project ep
			ON e.employee_id = ep.employee_id
		JOIN project p
			ON ep.project_id = p.project_id;
        
-- 22	Display employee name and all projects assigned to them.
		
		select e.employee_name,p.project_name
        from employee e join department d
			on e.department_id = d.department_id
        join project p 
        on d.department_id = p.department_id;
        # when everever we have the multiple tables better to use the bridge table ,that removes the unnecessary combinations.
        select e.employee_name, p.project_name
        from employee e join employee_project ep
			on e.employee_id = ep.employee_id
		join project p
			on ep.project_id = p.project_id;
        
        
        
-- 23	Display project name and the department responsible for that project.
		select p.project_name , d.department_name 
        from project p join department d
			on d.department_id = p.department_id;

-- 24	Display employees working on the E-Commerce Website project.
		select e.employee_name,p.project_name
        from employee e join employee_project ep
			on e.employee_id = ep.employee_id
			# using(employee_id)
        join project p 
        on ep.project_id = p.project_id and p.project_name = 'E-Commerce Website';
		
        
-- 25	Display employees working on projects with a budget greater than 400,000.
		select e.employee_name ,p.budget
        from employee e join employee_project ep
			on e.employee_id = ep.employee_id
      #   using(department_id)
        join project p 
        on p.project_id = ep.project_id  and p.budget > 400000;
        
-- 26	Display employee name, project name, and hours worked.
		select e.employee_name,p.project_name,ep.hours_worked
        from employee e join employee_project ep
			using(employee_id)
        join project p
			using(project_id);
        
        
-- 27	Display employees working on projects belonging to the IT department.
		# all employees in IT and all projects owned by IT, your query is correct. 
		select e.employee_name , p.project_name ,d.department_name
        from employee e join department d 
			using(department_id)
		join project p
			using (department_id) where d.department_name = 'IT';
		# If it means employees actually assigned to IT projects, you need the bridge table.
        select e.employee_name , p.project_name ,d.department_name
        from employee e join employee_project ep 
			using(employee_id)
		join project p
			on ep.project_id = p.project_id
		join department d 
			on p.department_id = d.department_id WHERE d.department_name = 'IT';
        
-- 28	Display employee name, department name, project name, and project budget.
		 select e.employee_name , p.project_name ,d.department_name
        from employee e join employee_project ep 
			using(employee_id)
		join project p
			on ep.project_id = p.project_id
		join department d 
			on p.department_id = d.department_id ;

-- 29	Display employees assigned to the Banking Application project.
		select e.employee_name, p.project_name 
        from employee e join employee_project ep
			using(employee_id)
		join project p
			on ep.project_id = p.project_id 
		where p.project_name = 'Banking Application';
        
-- 30	Display employees working more than 25 hours on a project.
		select e.employee_name ,ep.hours_worked
        from employee e join employee_project ep
			using(employee_id) where hours_worked > 25; 
		
        -- if the employee is in on department and only one proejct 
		select e.employee_name ,ep.hours_worked
        from employee e
        join employee_project ep
			using(employee_id) where hours_worked > 25; 
		
-- 31	Display project names and employees assigned to projects in Hyderabad departments.
		select p.project_name,e.employee_name  
        from employee e join employee_project ep
			on e.employee_id = ep.employee_id
		join project p 
			on ep.project_id = p.project_id
		join department d 
			on p.department_id = d.department_id 
		where d.location = 'Hyderabad';

-- 32	Display employees working on projects with a budget between 300,000 and 600,000.
		select e.employee_name, p.project_name,p.budget
        from employee e join employee_project ep 
			on e.employee_id = ep.employee_id
		join project p 
			on ep.project_id = p.project_id 
		where budget between 300000 and 600000;

-- 33	Display employee name, salary, project name, and hours worked.
		select e.employee_name,e.salary, p.project_name,ep.hours_worked
        from employee e join employee_project ep 
			on e.employee_id = ep.employee_id
		join project p 
			on ep.project_id = p.project_id ;

-- 34	Display employees who work on more than one project.
		select e.employee_name,count(ep.project_id)
        from employee e join employee_project ep 
			on e.employee_id = ep.employee_id
            group by ep.employee_id,e.employee_name 
            having count(ep.project_id) > 1 
            order by e.employee_id;
		
-- 35	Display project names and the names of employees from the Finance department assigned to them.
		select  p.project_name,e.employee_name
        from employee e join employee_project ep 
			on e.employee_id = ep.employee_id
		join project p 
			on ep.project_id = p.project_id 
		join department d
			on p.department_id = d.department_id
		where d.department_name = 'Finance';
-- 36	Display employees assigned to projects after 1 February 2024.
		select  ep.project_id,e.employee_name,ep.assigned_date
        from employee e join employee_project ep 
			on e.employee_id = ep.employee_id and ep.assigned_date > '2024-02-01'; 
            
-- 37	Display employee names, department names, and project names, sorted by project name.
		select  e.employee_name,p.project_name,d.department_name
        from employee e join employee_project ep 
			on e.employee_id = ep.employee_id
		join project p 
			on ep.project_id = p.project_id 
		join department d
			on p.department_id = d.department_id
		order by p.project_name;
		
-- 38	Display employees whose department name is IT and project budget is greater than 500,000.
		select  e.employee_name,p.project_name,d.department_name,p.budget
        from employee e join employee_project ep 
			on e.employee_id = ep.employee_id
		join project p 
			on ep.project_id = p.project_id and p.budget > 500000
		join department d
			on p.department_id = d.department_id and d.department_name = 'IT';
	
-- 39	Display employees working on projects with names containing 'System'.
		select  e.employee_name,p.project_name
        from employee e join employee_project ep 
			on e.employee_id = ep.employee_id
		join project p 
			on ep.project_id = p.project_id 
		where p.project_name like '%system%';
-- 40	Display employees whose project hours are at least 20 and whose salary exceeds 50,000.
		select  e.employee_name,ep.hours_worked,e.salary
        from employee e join employee_project ep 
			on e.employee_id = ep.employee_id
		where ep.hours_worked >= 20 and e.salary > 50000;



-- Level 3 – Joining 4 tables (41–60)
-- Focus: Employee + Department + Project + Employee_Project.
-- No.	Question
# 41	Display employee ID, employee name, employee department, project name, and hours worked.
        select e.employee_id,e.employee_name ,d.department_name,p.project_name,ep.hours_worked
        from employee e join employee_project ep 
			on e.employee_id = ep.employee_id
		join project p 
			on ep.project_id = p.project_id 
		join department d
			on p.department_id = d.department_id;
# 42	Display employees working on projects belonging to a different department from their own.
	 # result is 0 rows in my current data , all employees are workig in the same department
		SELECT 
			e.employee_name,
			ed.department_name AS employee_department,
			p.project_name,
			pd.department_name AS project_department
		FROM employee e
		JOIN employee_project ep
			ON e.employee_id = ep.employee_id
		JOIN project p
			ON ep.project_id = p.project_id
		JOIN department ed
			ON e.department_id = ed.department_id
		JOIN department pd
			ON p.department_id = pd.department_id
		WHERE e.department_id <> p.department_id;
		
# 43	Display employees whose department is IT but whose assigned project belongs to Finance.
		select *
        from employee e 
        join employee_project ep 
			on e.employee_id = ep.employee_id
		join project p
			on ep.project_id = p.project_id
		join department ed
			on e.department_id = ed.department_id
		join department pd
			on p.department_id = pd.department_id
            
		where ed.department_name = 'IT' and pd.department_name = 'Finance';  
        
# 44	Display employees working on projects belonging to their own department.
		select *
        from employee e 
        join employee_project ep 
			on e.employee_id = ep.employee_id
		join project p
			on ep.project_id = p.project_id
		join department ed
			on e.department_id = ed.department_id
		join department pd
			on p.department_id = pd.department_id
		where ed.department_name =  pd.department_name ; 
# 45	Display employees whose project budget is greater than their salary multiplied by 5.
		select e.employee_name ,p.budget as 'project budget', e.salary * 5  as 'employee by 5'
        from employee e 
        join employee_project ep 
			on e.employee_id = ep.employee_id
		join project p
			on ep.project_id = p.project_id
		where p.budget > e.salary*5;
		
# 46	Display employee name, employee department, project name, project department, and hours worked.
		select e.employee_name,ed.department_name,p.project_name,pd.department_name, ep.hours_worked
        from employee e 
        join employee_project ep 
			on e.employee_id = ep.employee_id
		join project p
			on ep.project_id = p.project_id
		join department ed
			on e.department_id = ed.department_id
		join department pd
			on p.department_id = pd.department_id;
# 47	Display employees assigned to projects after 15 February 2024 and earning more than 50,000.
		select *
        from employee e 
        join employee_project ep 
			on e.employee_id = ep.employee_id
		join project p
			on ep.project_id = p.project_id
		where ep.assigned_date > '2024-02-15' and e.salary >50000;
            
# 48	Display employees working on projects where the employee department is located in Chennai and the project budget exceeds 400,000.
		select *  
		from employee e 
        join employee_project ep 
			on e.employee_id = ep.employee_id
		join project p
			on ep.project_id = p.project_id
		join department ed
			on e.department_id = ed.department_id
		where ed.location = 'chennai' and p.budget > 400000;
# 49	Display employees assigned to projects in February 2024, including employee department, project department, and assignment date.
		select e.employee_name,ed.department_name as 'employee department',p.project_name ,pd.department_name as 'project department', ep.assigned_date
        from employee e 
        join employee_project ep 
			on e.employee_id = ep.employee_id
		join project p
			on ep.project_id = p.project_id
		join department ed
			on e.department_id = ed.department_id
		join department pd
			on p.department_id = pd.department_id
		where  month(ep.assigned_date) = 2
			and year(ep.assigned_date)= 2024;
# 50	Display employees who have worked on projects belonging to at least two different departments.
		select 
			e.employee_id,
			e.employee_name,
			COUNT(DISTINCT p.department_id) AS total_departments
		from employee e 
        join employee_project ep 
			on e.employee_id = ep.employee_id
		join project p
			on ep.project_id = p.project_id 
		group by e.employee_id,e.employee_name
		having count(DISTINCT p.department_id)>= 2;

        
# 51	Display employees whose assigned project department has a different location from their employee department.
		
        
# 52	Display employees assigned to projects where the project budget is between 300,000 and 900,000, ordered by budget descending.
# 53	Display employees whose project assignment date is earlier than their joining date.
# 54	Display employees who are assigned to projects managed by departments other than their own, along with both department names.
# 55	Display employees who have worked on projects where their department location is Hyderabad and project department location is Chennai.
# 56	Display employees assigned to projects where their project department is the same as their employee department and hours worked exceed 20.
# 57	Display employees who have worked on projects with a budget greater than 500,000 and whose job role contains 'Manager'.
# 58	Display employees who are assigned to projects after their joining date and have worked at least 25 hours.
# 59	Display employee name, project name, employee department location, project department location, and project budget.
# 60	Display employees assigned to projects whose department has a different department ID from their own, sorted by employee name and project name.

# Level 4 – INNER JOIN with aggregate functions (61–75)
# Focus: COUNT(), SUM(), AVG(), MAX(), MIN(), GROUP BY, HAVING.

# These are designed to practice grouping at different levels.
# No.	Question
# 61	Display department names and the number of employees in each department, along with average salary.
# 62	Find the total salary paid to employees in each department, displaying only departments where total salary exceeds 150,000.
# 63	Find the highest and lowest salary in each department.
# 64	Display project names and the total number of employees assigned to each project.
# 65	Display project names and total hours worked by all assigned employees.
# 66	Find the average hours worked per project, displaying only projects with an average above 25 hours.
# 67	Display projects having more than two employees assigned.
# 68	Find the total project budget handled by each department.
# 69	Find the total hours worked by employees in each department across all projects.
# 70	Display departments whose average employee salary is greater than 60,000.
# 71	Display projects where total assigned employee hours exceed 50.
# 72	Display department name, employee count, average salary, and total salary.
# 73	Display employees who are assigned to multiple projects, along with their total project hours.
# 74	Display department names and the number of distinct projects their employees are working on.
# 75	Display projects whose total assigned employee hours exceed the average total project hours across all projects.

------------------------------------------------------------------------------------------------------------------------------

# Level 5 – Advanced INNER JOIN (76–90)
# Focus: Subqueries, correlated subqueries, aggregate comparisons, and business logic.
# No.	Question
# 76	Display employees whose salary is greater than the average salary of their department.
# 77	Display employees earning the maximum salary in their respective departments.
# 78	Display employees who work on the project having the highest budget.
# 79	Display employees assigned to projects with a budget greater than the average project budget.
# 80	Find the department with the highest average employee salary.
# 81	Display employees who work on all projects belonging to their own department.
# 82	Find employees who are assigned to projects with more than one employee.
# 83	Display employees whose total working hours across all projects exceed 40.
# 84	Find the project with the maximum total working hours and display its employees.
# 85	Display employees who have worked on projects in at least two different departments.
# 86	Display employees who joined before their manager.
# 87	Display employees whose salary is greater than their manager's salary.
# 88	Display employees who share the same department and job role with at least one other employee.
# 89	Find employees whose total project hours are greater than the average total project hours per employee.
# 90	Display employees who have worked on every project assigned to their department.

# Level 6 – Interview-level tricky INNER JOIN (91–100)
# Focus: Self JOIN, duplicate combinations, many-to-many relationships, and aggregate JOIN problems.
# No.	Question
# 91	Display employee names along with their manager names using INNER JOIN.
# 92	Display employees who have the same manager as another employee.
# 93	Display pairs of employees working in the same department, excluding the same employee.
# 94	Display pairs of employees working on the same project, excluding the same employee.
# 95	Display pairs of employees working in different departments but on the same project.
# 96	Display employees whose department location is the same as their project department's location.
# 97	Display employees working on multiple projects and show the total number of projects and total hours worked.
# 98	Find departments that have employees and projects, displaying employee count and project count without double-counting.
# 99	Display employees whose manager belongs to a different department.
# 100	Display each employee, their manager, their department, their assigned projects, and total hours worked.




-- create database inner_join;
use inner_join;

create table if not exists department (
	department_id int,
    department_name varchar(40) not null,
    location varchar(30) ,
    
    primary key(department_id)
);

create table if not exists employee(
	employee_id int ,
    employee_name varchar(50) not null,
    salary decimal(10,2),
    job_role varchar(50),
    department_id int,
    manager_id int,
    joining_date date,
    primary key(employee_id),
	foreign key (department_id) references department(department_id), 
    -- here it this called as self referencing....
	foreign key (manager_id) references employee(employee_id) 
);

create table if not exists project(
	project_id int,
    project_name varchar(50),
    budget decimal(12,2),
    department_id int,
    
    primary key(project_id),
    foreign key(department_id) references department(department_id)
    
);

create table if not exists employee_project(
	employee_id int,
    project_id int,
    hours_worked int,
    assigned_date date,
    
    primary key(employee_id,project_id),
    foreign key (employee_id) references employee(employee_id),
    foreign key(project_id) references project(project_id)
);


INSERT INTO department
VALUES
(1, 'IT', 'Hyderabad'),
(2, 'HR', 'Bangalore'),
(3, 'Finance', 'Chennai'),
(4, 'Marketing', 'Mumbai'),
(5, 'Sales', 'Delhi'),
(6, 'Operations', 'Pune');


INSERT INTO employee
VALUES
(101, 'Arun', 90000, 'Manager', 1, NULL, '2020-01-15'),
(102, 'Bala', 60000, 'Developer', 1, 101, '2021-03-10'),
(103, 'Charan', 75000, 'Developer', 1, 101, '2022-05-20'),
(104, 'Divya', 50000, 'Tester', 1, 101, '2023-02-11'),
(105, 'Eswar', 85000, 'HR Manager', 2, NULL, '2019-07-01'),
(106, 'Farah', 45000, 'HR Executive', 2, 105, '2022-08-15'),
(107, 'Gopal', 80000, 'Accountant', 3, NULL, '2020-11-21'),
(108, 'Harini', 55000, 'Financial Analyst', 3, 107, '2023-04-12'),
(109, 'Ishaan', 70000, 'Marketing Manager', 4, NULL, '2021-01-05'),
(110, 'Jaya', 40000, 'Marketing Executive', 4, 109, '2023-09-18'),
(111, 'Kiran', 65000, 'Sales Executive', 5, NULL, '2022-06-25'),
(112, 'Lakshmi', 48000, 'Sales Executive', 5, 111, '2024-01-10'),
(113, 'Manoj', 52000, 'Developer', 1, 101, '2024-02-15'),
(114, 'Nisha', 58000, 'Analyst', 3, 107, '2024-03-01');


INSERT INTO project
VALUES
(201, 'E-Commerce Website', 500000, 1),
(202, 'Banking Application', 800000, 1),
(203, 'Employee Management System', 300000, 2),
(204, 'Payroll System', 400000, 3),
(205, 'Digital Marketing', 250000, 4),
(206, 'Sales Automation', 350000, 5),
(207, 'Cloud Migration', 900000, 1),
(208, 'Financial Dashboard', 450000, 3);



INSERT INTO employee_project
VALUES
(101, 201, 20, '2024-01-01'),
(102, 201, 35, '2024-01-05'),
(103, 201, 30, '2024-01-10'),
(104, 201, 25, '2024-01-12'),
(102, 202, 15, '2024-02-01'),
(103, 202, 20, '2024-02-05'),
(113, 202, 30, '2024-02-10'),
(101, 207, 10, '2024-03-01'),
(102, 207, 25, '2024-03-05'),
(105, 203, 20, '2024-01-15'),
(106, 203, 30, '2024-01-20'),
(107, 204, 25, '2024-02-01'),
(108, 204, 35, '2024-02-05'),
(114, 208, 20, '2024-03-10'),
(107, 208, 15, '2024-03-12'),
(109, 205, 25, '2024-01-25'),
(110, 205, 30, '2024-02-01'),
(111, 206, 35, '2024-02-15'),
(112, 206, 20, '2024-02-20');