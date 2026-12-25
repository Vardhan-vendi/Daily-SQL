
USE WINDOW_FUNCTION;

select * from employee;

select * from department;

select * from employee join department using(department_id);


#  											    Section 1 – ROW_NUMBER()
												------------------------
# OBJECTIVE: Assign a unique sequential number to each row based on a specified ordering.
# Syntax:
			# ROW_NUMBER() OVER (
			--     PARTITION BY column_name
			--     ORDER BY column_name
			-- )

# Requirements:
----------------

# 1. Display all employees with a row number based on salary in descending order.
	select * ,row_number() over(order by salary desc) as 'row_number' from employee ;

# 2. Display employees with row numbers separately for each department, ordered by salary descending.
	select * ,row_number() over(PARTITION BY department_id order by salary desc) as 'row_number' from employee;

# 3. Display employees with row numbers separately for each gender, ordered by salary ascending.
	SELECT * ,row_number() over(partition by gender order by salary) as 'row_number' from employee ;

# 4. Display the highest-paid employee from each department using ROW_NUMBER().
	select * from
	(select *,ROW_NUMBER() over(PARTITION BY department_id order by salary desc) as 'row_number'
	from employee) as rowTable
	where `row_number` = 1;
	   # ACCURATE RESULTS... 
	   # USING SUB QUERIES
	   select * from employee e where salary =
	   (SELECT max(salary) from employee e1 where e1.department_id= e.department_id);
		
	   
	   #USING WINDOW FUNCTIONS
	select * from
	(select *,DENSE_RANK() over(PARTITION BY department_id order by salary desc) as 'row_number'
	from employee) as rowTable
	where `row_number` = 1;

# 5. Display the second-highest-paid employee from each department.
	select * ,dense_rank() over(partition by department_id order by salary desc) as 'rank' ,COUNT(*) OVER(
			   PARTITION BY department_id
		   ) AS employee_count
	 from employee;
	select * from (select *,DENSE_RANK() OVER(PARTITION BY department_id order by salary desc) as 'Rank'
	from employee )as result where `rank` = 2;

# 6. Display the lowest-paid employee from each department.
	select * from
	(select * ,DENSE_RANK() over(partition by department_id order by salary) as `rank` from employee) as `new table` 
    where `rank` = 1;
    
# 7. Display the first two highest-paid employees from each department.
	select * from (select *,row_number() over(partition by department_id order by salary desc) as `rank` from employee) as new_table 
			where `rank` in (1,2);
			
# 8. Display employees with row numbers based on hire date, oldest employee first.
	select *,row_number() over(order by hire_date ) as hiring_order from employee;
        
        
# 9. Display the latest hired employee from each department.
	select * from 
	(select *,row_number() over(PARTITION BY department_id order by hire_date desc) as hiring_order from employee) as new_table
	where hiring_order =1;
		
	# accuracte output
	select * from (
	select *,rank() over(partition by department_id order by hire_date desc )as hiring_order,COUNT(*) OVER(
		   PARTITION BY department_id, hire_date
	   ) AS hiring_count from employee) as new_table
	where hiring_order =1;
	
	  select * from (
	select *,DENSE_RANK() over(partition by department_id order by hire_date desc )as hiring_order from employee) as new_table
	where hiring_order =1;
        
# 10. Display the third-highest-paid employee across the entire organization.
	explain select * from
	(select *,dense_rank() over(PARTITION BY department_id)as salary_order from employee) as new_table where salary_order =3;
	explain select * from
	(select *,dense_rank() over(order by salary desc)as salary_order from employee) as new_table where salary_order =3;

# 												 Section 2 – RANK() 
												-------------------
                                                
# OBJECTIVE: Assign rankings based on values. Equal values receive the same rank, and the next rank is skipped.

# Example:
# Salary	Rank
# 80000	1
# 75000	2
# 75000	2
# 70000	4
# Syntax:
			# RANK() OVER (
			--     PARTITION BY column_name
			--     ORDER BY column_name DESC
			-- )


# Requirements:
# 1. Rank all employees based on salary in descending order.
# 2. Rank employees separately within each department based on salary.
# 3. Rank employees separately within each gender based on salary.
# 4. Display employees whose salary rank is 1 across the organization.
# 5. Display employees whose salary rank is 2 across the organization.
# 6. Display all employees who share the highest salary in their department.
# 7. Display all employees who share the second-highest salary in each department.
# 8. Rank employees based on hire date, newest hire receiving rank 1.
# 9. Rank employees within each department based on salary in ascending order.
# 10. Display employees whose salary rank is less than or equal to 3 within their department.
# 5. Section 3 – DENSE_RANK() (10 questions)
# Objective: Assign rankings without skipping numbers when duplicate values exist.

# Example:
# Salary	Dense Rank
# 80000	1
# 75000	2
# 75000	2
# 70000	3
# Syntax:
# DENSE_RANK() OVER (
#     PARTITION BY column_name
#     ORDER BY column_name DESC
# )


# Requirements:
# 1. Display all employees with dense ranks based on salary.
# 2. Display dense ranks separately for each department.
# 3. Display dense ranks separately for each gender.
# 4. Find the second-highest distinct salary in the organization.
# 5. Find the third-highest distinct salary in the organization.
# 6. Find the second-highest distinct salary in each department.
# 7. Find the third-highest distinct salary in each department.
# 8. Display employees whose dense rank is 1 within their department.
# 9. Display employees whose dense rank is less than or equal to 3 within their department.
# 10. Rank employees based on salary in ascending order using DENSE_RANK() and display the bottom two distinct salary groups in each department.
# 6. Section 4 – ROW_NUMBER() + RANK() (10 questions)
# Objective: Understand the difference between unique row numbering and ranking when duplicate values exist.

# Requirements:
# 1. Display employee name, salary, ROW_NUMBER and RANK across the entire organization.
# 2. Display ROW_NUMBER and RANK separately within each department.
# 3. Display ROW_NUMBER and RANK separately within each gender.
# 4. Display the highest-paid employee from each department using ROW_NUMBER and show their RANK.
# 5. Display all employees who share the highest salary in each department using RANK and show their ROW_NUMBER.
# 6. Display the second employee according to ROW_NUMBER and the second rank according to RANK for each department.
# 7. Display employees having ROW_NUMBER less than or equal to 3 and RANK less than or equal to 3 within each department.
# 8. Display employees whose ROW_NUMBER and RANK are different.
# 9. Compare ROW_NUMBER and RANK when employees are ordered by salary descending across the organization.
# 10. Display the top three employees in each department, ensuring that all employees tied at rank 3 are included.
# 7. Section 5 – ROW_NUMBER() + DENSE_RANK() (10 questions)
# Requirements:
# 1. Display employee name, salary, ROW_NUMBER and DENSE_RANK across the organization.
# 2. Display both functions separately within each department.
# 3. Display both functions separately within each gender.
# 4. Find the highest-paid employee in each department using ROW_NUMBER and display their DENSE_RANK.
# 5. Display all employees belonging to the second-highest distinct salary group in each department.
# 6. Display employees whose ROW_NUMBER is less than or equal to 3 and DENSE_RANK is less than or equal to 3.
# 7. Display employees whose ROW_NUMBER and DENSE_RANK are different.
# 8. Display the second employee by ROW_NUMBER and the second distinct salary group by DENSE_RANK in each department.
# 9. Display the first three employees based on hire date and their salary-based DENSE_RANK within each department.
# 10. Display employees having DENSE_RANK = 2 but different ROW_NUMBER values within their departments.
# 8. Section 6 – RANK() + DENSE_RANK() (10 questions)
# Requirements:
# 1. Display employee name, salary, RANK and DENSE_RANK across the organization.
# 2. Display both ranking functions separately within each department.
# 3. Display both ranking functions separately within each gender.
# 4. Display employees having RANK = 2 and show their DENSE_RANK.
# 5. Display employees having DENSE_RANK = 2 and show their RANK.
# 6. Display employees whose RANK and DENSE_RANK are different.
# 7. Find the second-highest salary group in each department using both functions.
# 8. Find the third-highest distinct salary group in the organization using both functions.
# 9. Display the top three salary ranks in each department using both functions and compare the results.
# 10. Display the difference between RANK and DENSE_RANK for every employee and identify where salary duplicates cause gaps.
# 9. Section 7 – Aggregate Window Functions (10 questions)
# Objective: Perform aggregate calculations without collapsing multiple employee rows into a single row.

# Functions to practice:
# - SUM()
# - AVG()
# - COUNT()
# - MAX()
# - MIN()
# Syntax:
# SUM(salary) OVER (
#     PARTITION BY department_id
# )


# Requirements:
# 1. Display every employee along with the total salary of the entire organization.
# 2. Display every employee along with their department's total salary.
# 3. Display every employee along with the average salary of their department.
# 4. Display every employee along with the highest salary in their department.
# 5. Display every employee along with the lowest salary in their department.
# 6. Display every employee along with the employee count in their department.
# 7. Display every employee along with the total salary of their gender group.
# 8. Display every employee along with the average salary of their gender group.
# 9. Calculate the running total of salaries across the organization ordered by employee ID.
# 10. Calculate the running total of salaries separately within each department ordered by employee ID.
# 10. Section 8 – LAG() and LEAD() (10 questions)
# Objective: Access values from previous and subsequent rows without performing self-joins.
# - LAG() – Access a previous row's value.
# - LEAD() – Access a subsequent row's value.
# Syntax:
# LAG(salary, 1) OVER (
#     ORDER BY employee_id
# )

# LEAD(salary, 1) OVER (
#     ORDER BY employee_id
# )


# Requirements:
# 1. Display every employee's salary along with the previous employee's salary based on employee ID.
# 2. Display every employee's salary along with the next employee's salary.
# 3. Display employee name, current salary and previous salary within the same department.
# 4. Display employee name, current salary and next salary within the same department.
# 5. Calculate the salary difference between the current employee and previous employee.
# 6. Calculate the salary difference between the current employee and next employee.
# 7. Display employees whose salary is greater than the previous employee's salary within their department.
# 8. Display employees whose salary is lower than the next employee's salary within their department.
# 9. Display the previous two employees' salaries using LAG with offset 2.
# 10. Display the salary difference between the current employee and the employee two positions ahead using LEAD with offset 2.
# 11. Section 9 – NTILE(), FIRST_VALUE() and LAST_VALUE() (10 questions)
# Objective: Learn distribution, first-value and last-value analytical operations.

# Functions:
# - NTILE(n) – Divides rows into approximately equal groups.
# - FIRST_VALUE() – Returns the first value in a window.
# - LAST_VALUE() – Returns the last value in a window.
# Syntax:
# NTILE(3) OVER (
#     ORDER BY salary DESC
# )


# FIRST_VALUE(salary) OVER (
#     PARTITION BY department_id
#     ORDER BY salary DESC
# )


# LAST_VALUE(salary) OVER (
#     PARTITION BY department_id
#     ORDER BY salary DESC
#     ROWS BETWEEN UNBOUNDED PRECEDING
#     AND UNBOUNDED FOLLOWING
# )


# Requirements:
# 1. Divide all employees into 2 salary-based groups using NTILE().
# 2. Divide all employees into 3 salary-based groups using NTILE().
# 3. Divide all employees into 4 salary-based groups using NTILE().
# 4. Divide employees into 2 salary-based groups separately within each department.
# 5. Display every employee along with the highest salary in their department using FIRST_VALUE().
# 6. Display every employee along with the lowest salary in their department using FIRST_VALUE() with ascending salary order.
# 7. Display every employee along with the highest salary in their department using LAST_VALUE().
# 8. Display every employee along with the lowest salary in their department using LAST_VALUE().
# 9. Display the first hired employee's name and hire date in each department using FIRST_VALUE().
# 10. Display the latest hired employee's name and hire date in each department using LAST_VALUE().
# Important: Pay attention to the window frame when using LAST_VALUE(). Without an appropriate frame, you may get the current row's value instead of the last value in the entire partition.
# 12. Section 10 – Mixed Window Function Challenges (10 questions)
# Now combine everything.

# Requirements:
# 1. Display employee name, department name, salary, ROW_NUMBER, RANK and DENSE_RANK based on salary within each department.
# 2. Display the highest-paid employee from every department along with the department's average salary and total salary.
# 3. Display the top three distinct salary groups in each department, including all employees belonging to those groups.
# 4. Display employee name, salary, previous salary, next salary and salary difference from the previous employee within each department.
# 5. Divide employees into three salary groups within each department and rank them based on salary.
# 6. Display each employee's salary, department's maximum salary, department's minimum salary and average salary.
# 7. Find the second-highest distinct salary in every department and display all employees receiving that salary.
# 8. Display each employee's salary rank, department-wise salary rank and organization-wide salary rank.
# 9. Display the running total of salaries and the department's total salary for every employee.
# 10. Display the highest-paid, second-highest-paid and lowest-paid employees in every department, handling duplicate salaries correctly.
# 13. Important practice rules
# Since you're using MySQL, make sure you are using MySQL 8.0 or later.

# Keep these rules in mind:
# Function	Handles duplicates?	Skips ranks?
# ROW_NUMBER()	Gives unique numbers	No
# RANK()	Same rank for ties	Yes
# DENSE_RANK()	Same rank for ties	No
# NTILE()	Distributes rows into groups	Not applicable
# LAG()	Previous row	Not applicable
# LEAD()	Next row	Not applicable
# A few important challenges
# 1. ROW_NUMBER and duplicate salaries

# Always consider adding employee_id as a secondary sorting column when you need deterministic row numbering.
# ROW_NUMBER() OVER (
#     PARTITION BY department_id
#     ORDER BY salary DESC, employee_id
# )


# 2. RANK vs DENSE_RANK

# Use the same dataset to compare both functions. Don't change the ordering between your experiments.

# 3. Window functions vs GROUP BY

# Remember:
# - GROUP BY reduces rows into groups.
# - Window functions preserve individual rows while calculating over a group of rows.
# 4. Window functions and subqueries

# Practice filtering window-function results using a subquery or CTE because you cannot directly use window functions in WHERE.

# Example structure:
# SELECT *
# FROM (
#     SELECT employee_name,
#            salary,
#            department_id,
#            DENSE_RANK() OVER (
#                PARTITION BY department_id
#                ORDER BY salary DESC
#            ) AS salary_rank
#     FROM employee
# ) ranked_employees
# WHERE salary_rank = 2;

################# TABLE CREATION AND DATA ROWS######################

# create database WINDOW_FUNCTION;
# CREATE TABLE department (
#     department_id INT PRIMARY KEY,
#     department_name VARCHAR(30),
#     location VARCHAR(30)
# );

# INSERT INTO department VALUES
# (10, 'IT', 'Hyderabad'),
# (20, 'HR', 'Chennai'),
# (30, 'Finance', 'Bangalore'),
# (40, 'Marketing', 'Mumbai'),
# (50, 'Sales', 'Delhi'),
# (60, 'Operations', 'Pune');


# CREATE TABLE employee (
#     employee_id INT PRIMARY KEY,
#     employee_name VARCHAR(30),
#     gender VARCHAR(10),
#     salary DECIMAL(10,2),
#     department_id INT,
#     hire_date DATE,
#     manager_id INT,
#     FOREIGN KEY (department_id)
#         REFERENCES department(department_id)
# );

# INSERT INTO employee VALUES
# (101, 'Arun', 'Male', 60000, 10, '2020-01-15', NULL),
# (102, 'Bala', 'Male', 75000, 10, '2019-03-10', 101),
# (103, 'Chitra', 'Female', 75000, 10, '2021-06-20', 101),
# (104, 'Divya', 'Female', 50000, 20, '2022-02-11', NULL),
# (105, 'Ethan', 'Male', 65000, 20, '2020-08-05', 104),
# (106, 'Farah', 'Female', 80000, 30, '2018-07-12', NULL),
# (107, 'Gopal', 'Male', 55000, 30, '2021-09-18', 106),
# (108, 'Hari', 'Male', 80000, 30, '2019-11-25', 106),
# (109, 'Isha', 'Female', 45000, 40, '2023-01-10', NULL),
# (110, 'Jay', 'Male', 60000, 40, '2022-05-14', 109),
# (111, 'Kiran', 'Male', 70000, 50, '2020-12-01', NULL),
# (112, 'Lakshmi', 'Female', 70000, 50, '2021-04-22', 111),
# (113, 'Manoj', 'Male', 50000, 60, '2023-06-16', NULL);