
CREATE DATABASE sql_practice;

USE sql_practice;


CREATE DATABASE sql_practice;

USE sql_practice;

CREATE TABLE department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL,
    location VARCHAR(50),
    budget DECIMAL(12,2)
);

CREATE TABLE employee (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    gender VARCHAR(10),
    salary DECIMAL(10,2),
    hire_date DATE,
    job_role VARCHAR(50),
    city VARCHAR(50),
    department_id INT,
    manager_id INT,

    FOREIGN KEY (department_id)
        REFERENCES department(department_id),

    FOREIGN KEY (manager_id)
        REFERENCES employee(employee_id)
);


INSERT INTO department VALUES
(1, 'IT', 'Hyderabad', 1000000),
(2, 'HR', 'Bangalore', 500000),
(3, 'Finance', 'Chennai', 750000),
(4, 'Marketing', 'Mumbai', 650000),
(5, 'Data Analytics', 'Pune', 900000);

INSERT INTO employee VALUES
(101, 'Rahul Sharma', 'rahul@gmail.com', 'Male', 85000, '2021-01-15', 'Senior Developer', 'Hyderabad', 1, NULL),
(102, 'Priya Reddy', 'priya@gmail.com', 'Female', 65000, '2022-03-10', 'Developer', 'Bangalore', 1, NULL),
(103, 'Kiran Kumar', 'kiran@gmail.com', 'Male', 55000, '2023-06-20', 'Software Engineer', 'Chennai', 1, NULL),
(104, 'Sneha Rao', 'sneha@gmail.com', 'Female', 95000, '2020-11-05', 'Team Lead', 'Hyderabad', 1, NULL),
(105, 'Arjun Verma', 'arjun@gmail.com', 'Male', 75000, '2021-08-12', 'Backend Developer', 'Bangalore', 1, NULL),
(106, 'Divya Singh', 'divya@gmail.com', 'Female', 70000, '2022-09-18', 'Frontend Developer', 'Pune', 1, 101),
(107, 'Vikram Raju', 'vikram@gmail.com', 'Male', 120000, '2018-07-22', 'Technical Lead', 'Mumbai', 1, 101),
(108, 'Ananya Das', 'ananya@gmail.com', 'Female', 60000, '2023-09-14', 'Java Developer', 'Hyderabad', 1, 104),

(109, 'Lakshmi Devi', 'lakshmi@gmail.com', 'Female', 42000, '2024-01-20', 'HR Executive', 'Hyderabad', 2, NULL),
(110, 'Rohit Mehta', 'rohit@gmail.com', 'Male', 55000, '2021-02-25', 'HR Manager', 'Bangalore', 2, NULL),
(111, 'Pooja Nair', 'pooja@gmail.com', 'Female', 48000, '2022-05-19', 'Recruiter', 'Pune', 2, 110),
(112, 'Suresh Babu', 'suresh@gmail.com', 'Male', 38000, '2024-03-11', 'HR Assistant', 'Chennai', 2, 110),
(113, 'Meena Iyer', 'meena@gmail.com', 'Female', 62000, '2020-12-01', 'Talent Acquisition Lead', 'Bangalore', 2, 110),
(114, 'Tarun Sharma', 'tarun@gmail.com', 'Male', 45000, '2023-05-25', 'HR Executive', 'Hyderabad', 2, 110),

(115, 'Naveen Reddy', 'naveen@gmail.com', 'Male', 82000, '2019-10-30', 'Finance Manager', 'Pune', 3, NULL),
(116, 'Swathi Rao', 'swathi@gmail.com', 'Female', 50000, '2022-08-17', 'Accountant', 'Chennai', 3, NULL),
(117, 'Ajay Kumar', 'ajay@gmail.com', 'Male', 78000, '2020-06-05', 'Financial Analyst', 'Mumbai', 3, NULL),
(118, 'Kavya Reddy', 'kavya@gmail.com', 'Female', 58000, '2023-07-15', 'Accountant', 'Bangalore', 3, 115),
(119, 'Manoj Gupta', 'manoj@gmail.com', 'Male', 46000, '2024-02-10', 'Junior Accountant', 'Hyderabad', 3, 115),
(120, 'Neha Kapoor', 'neha@gmail.com', 'Female', 90000, '2021-04-12', 'Senior Financial Analyst', 'Chennai', 3, 115),

(121, 'Aditya Rao', 'aditya@gmail.com', 'Male', 115000, '2018-03-19', 'Marketing Manager', 'Mumbai', 4, NULL),
(122, 'Harika Reddy', 'harika@gmail.com', 'Female', 60000, '2022-11-08', 'Digital Marketer', 'Pune', 4, NULL),
(123, 'Sanjay Kumar', 'sanjay@gmail.com', 'Male', 48000, '2023-12-15', 'SEO Executive', 'Chennai', 4, NULL),
(124, 'Bhavana Singh', 'bhavana@gmail.com', 'Female', 75000, '2020-08-21', 'Marketing Analyst', 'Hyderabad', 4, 121),
(125, 'Ramesh Babu', 'ramesh@gmail.com', 'Male', 52000, '2023-09-10', 'Content Strategist', 'Bangalore', 4, 121),

(126, 'Sravani Das', 'sravani@gmail.com', 'Female', 95000, '2019-09-11', 'Data Scientist', 'Pune', 5, NULL),
(127, 'Gowtham Raju', 'gowtham@gmail.com', 'Male', 130000, '2017-05-14', 'Data Engineering Lead', 'Mumbai', 5, NULL),
(128, 'Nithya Iyer', 'nithya@gmail.com', 'Female', 70000, '2023-12-05', 'Data Analyst', 'Chennai', 5, 126),
(129, 'Varun Mehta', 'varun@gmail.com', 'Male', 88000, '2021-07-19', 'BI Developer', 'Hyderabad', 5, 126),
(130, 'Keerthi Rao', 'keerthi@gmail.com', 'Female', 65000, '2022-02-28', 'Junior Data Analyst', 'Bangalore', 5, 126);

INSERT INTO employee VALUES
(131, 'Rao', 'rao@gmail.com', 'Fe/_male', 65000, '2022-02-28', 'Junior Data Analyst', 'Bangalore', 5, 126);
