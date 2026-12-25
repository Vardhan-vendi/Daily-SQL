use sql_practice;

select * from  department;
# 	department_id	department_name		location	budget
# 	1	       			IT				Hyderabad	1000000.00
# 	2					HR				Bangalore	500000.00
# 	3					Finance			Chennai		750000.00
# 	4					Marketing		Mumbai		650000.00
# 	5					Data Analytics	Pune		900000.00
				
select * from employee;

# employee_id		employee_name	email				gender	salary		hire_date	job_role			city		department_id	manager_id
# 101				Rahul Sharma	rahul@gmail.com		Male	85000.00	2021-01-15	Senior Developer	Hyderabad		1	
# 102				Priya Reddy		priya@gmail.com		Female	65000.00	2022-03-10	Developer			Bangalore		1	
# 103				Kiran Kumar		kiran@gmail.com		Male	55000.00	2023-06-20	Software Engineer	Chennai			1	
# 104				Sneha Rao		sneha@gmail.com		Female	95000.00	2020-11-05	Team Lead			Hyderabad		1	
# 105				Arjun Verma		arjun@gmail.com		Male	75000.00	2021-08-12	Backend Developer	Bangalore		1	
# 106				Divya Singh		divya@gmail.com		Female	70000.00	2022-09-18	Frontend Developer	Pune			1				101
# 107				Vikram Raju		vikram@gmail.com	Male	120000.00	2018-07-22	Technical Lead		Mumbai			1				101
# 108				Ananya Das		ananya@gmail.com	Female	60000.00	2023-09-14	Java Developer		Hyderabad		1				104
# 109				Lakshmi Devi	lakshmi@gmail.com	Female	42000.00	2024-01-20	HR Executive		Hyderabad		2	
# 110				Rohit Mehta		rohit@gmail.com		Male	55000.00	2021-02-25	HR Manager			Bangalore		2	
# 111				Pooja Nair		pooja@gmail.com		Female	48000.00	2022-05-19	Recruiter			Pune			2				110
# 112				Suresh Babu		suresh@gmail.com	Male	38000.00	2024-03-11	HR Assistant		Chennai			2				110
# 113				Meena Iyer		meena@gmail.com		Female	62000.00	2020-12-01	Talent Acquisition 	Bangalore		2				110
# 114				Tarun Sharma	tarun@gmail.com		Male	45000.00	2023-05-25	HR Executive		Hyderabad		2				110
# 115				Naveen Reddy	naveen@gmail.com	Male	82000.00	2019-10-30	Finance Manager		Pune			3	
# 116				Swathi Rao		swathi@gmail.com	Female	50000.00	2022-08-17	Accountant			Chennai			3	
# 117				Ajay Kumar		ajay@gmail.com		Male	78000.00	2020-06-05	Financial Analyst	Mumbai			3	
# 118				Kavya Reddy		kavya@gmail.com		Female	58000.00	2023-07-15	Accountant			Bangalore		3				115
# 119				Manoj Gupta		manoj@gmail.com		Male	46000.00	2024-02-10	Junior Accountant	Hyderabad		3				115
# 120				Neha Kapoor		neha@gmail.com		Female	90000.00	2021-04-12	Senior F Analyst	Chennai			3				115
# 121				Aditya Rao	aditya@gmail.com		Male	115000.00	2018-03-19	Marketing Manager	Mumbai			4	
# 122				Harika Reddy	harika@gmail.com	Female	60000.00	2022-11-08	Digital Marketer	Pune			4	
# 123				Sanjay Kumar	sanjay@gmail.com	Male	48000.00	2023-12-15	SEO Executive		Chennai			4	
# 124				Bhavana Singh	bhavana@gmail.com	Female	75000.00	2020-08-21	Marketing Analyst	Hyderabad		4				121
# 125				Ramesh Babu	ramesh@gmail.com		Male	52000.00	2023-09-10	Content Strategist	Bangalore		4				121
# 126				Sravani Das	sravani@gmail.com		Female	95000.00	2019-09-11	Data Scientist		Pune			5	
# 127				Gowtham Raju	gowtham@gmail.com	Male	130000.00	2017-05-14	Data Engineering 	Mumbai			5	
# 128				Nithya Iyer	nithya@gmail.com		Female	70000.00	2023-12-05	Data Analyst		Chennai			5				126
# 129				Varun Mehta	varun@gmail.com			Male	88000.00	2021-07-19	BI Developer		Hyderabad		5				126
# 130				Keerthi Rao	keerthi@gmail.com		Female	65000.00	2022-02-28	Junior Data Analyst	Bangalore		5				126
# 131				Rao	rao@gmail.com					Female 	65000.00	2022-02-28	Junior Data Analyst	Bangalore		5				126
# 
# when working with non prime columns in where condition				
SET SQL_SAFE_UPDATES = 0;
update employee set gender ='female' where gender = 'Fe/_male'	;
SET SQL_SAFE_UPDATES = 1;			

# Level 1: Basic GROUP BY (1–10)
# Focus: Understanding how SQL creates groups.

# 1. Display the total number of employees in each department.
--  IN COUNT() OTHER THAN 'NULL' ,ANY VALIUE(EVEN 0) WILL PRODUCE THE COUNT VALUES BUT 'NUL' PRODUCE '0'
	-- -----------------------------
    select count(*) from employee;
    select count(null) from employee;
    select count(manager_id) from employee;
    select count(*),count(manager_id) from employee;
    -- -----------------------------
	SELECT department_id ,COUNT(employee_name)
    FROM EMPLOYEE 
		group by department_id;
	-- --------
	SELECT department_id,
		   (SELECT COUNT(*)
			FROM employee e2
			WHERE e2.department_id = e.department_id) AS employee_count
	FROM employee e;


# 2. Display the number of employees in each city.
		select city,count(employee_id) as 'number of employees' from employee  group by city;
        -- COUNTS FOR EACH EMPLOYEE
        select city ,(select count(*) from employee e2 where e2.city = e1.city) from  employee e1;
# 3. Display the number of employees based on gender.
	select gender ,count(*) as count from employee group by gender;
    
# 4. Display the average salary of employees in each department.
# 5. Display the maximum salary in each department.
# 6. Display the minimum salary in each department.
# 7. Display the total salary paid by each department.
select department_id, min(salary),max(salary),avg(salary),sum(salary),count(employee_id) from employee group by department_id;

# 8. Display the number of employees in each job role.
	select job_role,count(employee_id) from employee group by job_role; 
# 9. Display the number of employees hired in each year.
	 select year(hire_date),count(employee_id) from employee group by year(hire_date) order by year(hire_date) desc;
# 10. Display the average salary based on gender.
		select gender,avg(salary) from employee group by gender ;

#############################################################################

# Level 2: GROUP BY + Aggregate Functions (11–20)
# Focus: Combining COUNT(), SUM(), AVG(), MIN() and MAX().
# 11. Display department ID and employee count, average salary, and total salary.
		select department_id,avg(salary),sum(salary),count(employee_id) from employee group by department_id;
# 12. Display city and the highest salary in each city.
		select city,max(salary) from employee group by city;
# 13. Display department ID and the difference between maximum and minimum salary.
		select 
			department_id,min(salary) as min_salary,max(salary) as max_salary, (max(salary) -min(salary)) as differenece 
        from employee group by department_id;
        
        select department_id,max_salary , min_salary,max_salary - min_salary as differenece  from 
        (select department_id,max(salary) as max_salary,min(salary) as min_salary from employee  group by department_id) as dept_salary;
# 14. Display job role and average salary for each job role.
	select job_role,avg(salary) from employee group by job_role; 
# 15. Display gender and total salary paid to each gender.
	select gender,sum(salary) from employee group by gender;
# 16. Display department ID and the number of employees earning more than 60,000.
		select department_id ,count(employee_id)from employee where salary > 60000 group by department_id;
        # SALARY CANT BE USED...
		select department_id ,count(employee_id)from employee  group by department_id having AVG(salary) > 60000;
# 17. Display department ID and the number of employees hired before 2022.
	select department_id ,count(employee_id)
			from employee 
				where year(hire_date) < 2022
				group by department_id;
	select department_id ,count(employee_id)
		from employee
			where year(hire_date) <
				(select year(hire_date) from employee where employee_id = 101)
			group by department_id;
            
# 18. Display city and average salary of employees working in that city.
	select city ,avg(salary) from employee group by city;
# 19. Display department ID and the number of employees whose salary is between 50,000 and 90,000.
	select department_id,count(employee_id) from employee where salary between 50000 and 90000 group by department_id;
	select department_id,count(employee_id) from employee where salary in (50000,90000) group by department_id;
# 20. Display department ID and the number of employees whose names contain the letter 'a'.
	select department_id,count(employee_id) from employee where employee_name like '%a%' group by department_id;
	select department_id,count(employee_id) from employee where employee_name like 'a%' group by department_id;

# Level 3: GROUP BY + HAVING (21–30)
# Focus: Filtering groups after aggregation.

# 21. Display departments having more than 5 employees.
	select department_id,count(employee_id) from employee group by department_id having count(employee_id)>5;
	
    
# 22. Display cities having more than 3 employees.
		select city,count(employee_id) from employee  group by city having  count(employee_id) >3;
# 23. Display departments whose average salary is greater than 70,000.
		select department_id,department_name from department where department_id in 
        (select department_id from employee group by department_id having avg(salary)>70000);
        
 
# 24. Display departments whose total salary is greater than 250,000.
		select department_id from employee group by department_id having sum(salary) > 250000;
# 25. Display job roles having at least 2 employees.
	select job_role,count(employee_id) from employee group by job_role having count(employee_id) >= 2;

# 26. Display departments whose maximum salary is greater than 100,000.
		select department_id,count(employee_id) from employee group by department_id having max(salary) >100000;

# 27. Display departments whose minimum salary is less than 45,000.
	select department_id,count(employee_id) from employee group by department_id having min(salary) <45000;
# 28. Display genders whose average salary is greater than 65,000.
	select gender,count(employee_id) from employee group by gender having avg(salary) >65000;
    

# 29. Display cities where the total salary is greater than 200,000.
		select city,count(employee_id) from employee group by city having sum(salary) >200000;
# 30. Display departments having more than 3 employees and an average salary greater than 60,000.
	select department_id,count(employee_id),avg(salary) from employee 
    group by department_id having count(employee_id)> 3 and avg(salary) > 60000;
	
    SELECT @@sql_mode;
    select employee_id , salary,avg(salary) from employee GROUP BY employee_id;
# Level 4: Multiple Column GROUP BY (31–40)
# Focus: Grouping using two or more columns.
# 31. Display the employee count for each department and gender combination.
		select department_id ,gender,count(employee_id) from employee 
				group by department_id ,gender order by field(gender,'female','male');

# 32. Display the average salary for each department and gender combination.
	select department_id , avg(salary) from employee group by department_id ;
        
# 33. Display employee count for each city and gender combination.
	select city,gender,count(*) from employee 
				group by city, gender order by city,field(gender,'female','male');

# 34. Display the maximum salary for each department and job role combination.
		select job_role ,department_id,max(salary)  from employee group by department_id,job_role;

# 35. Display the total salary for each department and city combination.
	select department_id ,city ,sum(salary) from employee group by department_id,city;
# 36. Display employee count for each department and hire year.
		select department_id,year(hire_date) as hire_year ,count(employee_id) from employee group by department_id,hire_year ORDER BY hire_year desc;
# 37. Display average salary for each city and job role combination.
		select city , job_role ,avg(salary) from employee group by city,job_role order by city ;
# 38. Display the number of employees for each gender and job role combination.
		select job_role,gender ,count(employee_id)from employee group by job_role,gender order by gender;
# 39. Display departments and cities having more than one employee in each combination.
		select department_id,city,count(employee_id)  from employee group by department_id,city having count(employee_id)> 1 order by city;
# 40. Display department ID, gender, and average salary, but only show combinations where the average salary is greater than 60,000.
		select department_id,gender ,avg(salary) from employee group by department_id,gender having avg(employee_id) > 60000;

# Level 5: GROUP BY + JOINS + Subqueries (41–50)
# Focus: Combining both tables and applying your existing subquery knowledge.
# 41. Display department name and total number of employees in each department.
		select department_id,
				(select department_name from department d where d.department_id = e.department_id) as department_name,
                count(employee_id) from employee e group by department_id;

		with departmentCount as (
			select department_id,count(employee_id)as count  from employee group by department_id
        ),
        getDepartmentName as (
			select department_id,department_name from department 
        )
        select department_id,department_name,count from getDepartmentName join departmentCount using(department_id);

		select department_id,department_name,count(employee_id) from employee
			inner join department 
		using(department_id) group by department_id,department_name;

# 42. Display department name and average employee salary.
		select department_id ,
			(select department_name from department d where d.department_id = e.department_id) as departmentName
        ,avg(salary) as deptAvg from employee e GROUP BY department_id;
        
        with result as (
			select department_id,avg(salary) from employee group  by department_id
        ),
        result2 as (
			select department_id,department_name from department
        )
        select * from result join result2 using(department_id);

# 43. Display department name and maximum salary in each department.
		select department_id ,
			(select department_name from department d where d.department_id = e.department_id) as departmentName
        ,max(salary) as deptMax from employee e GROUP BY department_id;
        
        with result as (
			select department_id,max(salary) from employee group  by department_id
        ),
        result2 as (
			select department_id,department_name from department
        )
        select * from result join result2 using(department_id);
# 44. Display department name and total salary paid by each department.
		select department_id ,
			(select department_name from department d where d.department_id = e.department_id) as departmentName
        ,sum(salary) as deptTotal from employee e GROUP BY department_id;
        
        with result as (
			select department_id,sum(salary) from employee group  by department_id
        ),
        result2 as (
			select department_id,department_name from department
        )
        select * from result join result2 using(department_id);
# 45. Display department names having more than 3 employees.
# 46. Display department names whose average employee salary is greater than 70,000.
# 47. Display department name and the number of male and female employees in each department.
# 48. Display department names where the total employee salary is greater than the department budget.
# 49. Display departments whose employee count is greater than the overall average employee count per department.
# 50. Display department name, employee count, average salary, and maximum salary for departments having more than 3 employees.