CREATE DATABASE Employee;
USE Employee;
CREATE TABLE department (
	department_id int,
    department_name VARCHAR (50)
);
CREATE TABLE location (
	location_id int,
    location_name VARCHAR (100)
);
CREATE TABLE Employees (
	employee_id int,
    employee_name VARCHAR (100),
    gender enum ('M','F'),
    age int,
    hire_date DATE,
    designation VARCHAR (100),
    salary decimal (10,2),
    department_id int,
    location_id int
);
insert into department (department_id, department_name) values
(101,'HR'),
(102,'IT'),
(103,'FINANCE'),
(104,'MARKETING'),
(105,'SALES');
SELECT *FROM department;

insert into location (location_id, location_name) values
(201,'MUMBAI'),
(202,'BANGALORE'),
(203,'COIMBATORE'),
(204,'HYDERABAD'),
(205,'CHENNAI');
SELECT *FROM location;

insert into Employees (employee_id, employee_name, gender, age, hire_date, designation, salary, department_id, location_id) values
(1001, 'Arun', 'M', 25, '2023-06-15', 'HR Executive', 28000, 101, 201),
(1002, 'Priya', 'F', 27, '2022-03-10', 'Software Developer', 45000, 102, 202),
(1003, 'Karthik', 'M', 30, '2021-08-20', 'Accountant', 35000, 103, 203),
(1004, 'Divya', 'F', 24, '2024-01-12', 'Marketing Executive', 30000, 104, 204),
(1005, 'Suresh', 'M', 29, '2022-11-05', 'Sales Manager', 50000, 105, 205);
SELECT *FROM Employees;

ALTER TABLE Employees ADD email VARCHAR (100);
SELECT *FROM Employees;

ALTER TABLE Employees MODIFY designation VARCHAR (100);
SELECT *FROM Employees;

ALTER TABLE Employees DROP COLUMN age;
SELECT *FROM Employees;

ALTER TABLE Employees RENAME COLUMN hire_date TO date_of_joining;
SELECT *FROM Employees;

RENAME TABLE department TO Departments_Info;
SELECT *FROM Departments_Info;

RENAME TABLE location TO Locations;
SELECT *FROM Locations;

TRUNCATE TABLE Employees;
SELECT *FROM Employees;

DROP TABLE Employees;
DROP DATABASE Employee;

/*Constraints*/

DROP DATABASE IF EXISTS Employee;
Create DATABASE Employees;
USE Employees;
CREATE TABLE department (
	department_id int primary key,
    department_name VARCHAR (50) NOT NULL UNIQUE
);

CREATE TABLE location (
	location_id int primary key,
    location_name VARCHAR (100) NOT NULL UNIQUE
);

CREATE TABLE Employees (
	employee_id int primary key,
    employee_name VARCHAR (100) NOT NULL UNIQUE,
    gender enum ('M','F'),
    age int check (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR (100),
    salary decimal (10,2),
    department_id int,
    location_id int,
    FOREIGN KEY (department_id) REFERENCES department(department_id),
	FOREIGN KEY (location_id) REFERENCES location(location_id)
);

SHOW DATABASES
