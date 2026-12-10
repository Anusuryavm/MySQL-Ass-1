# MySQL Assignment 1 – Employee Database Management (DDL & Constraints)

## 📌 Project Overview
This repository contains my first MySQL assignment focused on **Data Definition Language (DDL)** commands, basic **Data Manipulation (DML)** operations, and **Database Constraints**. The project demonstrates how to create, populate, modify, rename, truncate, and drop database objects, followed by rebuilding the schema with relational integrity constraints using MySQL Workbench.

---

## 📂 Repository Contents
* **`My SQL 1st assignment.sql`** – Complete SQL script covering database setup, table alterations, cleanup, and schema recreation with constraints.
* **`MySQL Ass PDF.pdf`** – Step-by-step execution screenshots and query output logs from MySQL Workbench.

---

## 🛠️ Key Concepts & SQL Operations Covered

### 1. Database & Table Creation (`CREATE`, `USE`)
* Created the initial `Employee` database and defined three core tables:
  * `department` (`department_id`, `department_name`)
  * `location` (`location_id`, `location_name`)
  * `Employees` (`employee_id`, `employee_name`, `gender`, `age`, `hire_date`, `designation`, `salary`, `department_id`, `location_id`)

### 2. Data Insertion & Retrieval (`INSERT`, `SELECT`)
* Populated sample records across all three tables (5 departments, 5 Indian office locations, and 5 employee profiles) and verified entries using `SELECT` statements.

### 3. Schema Modification (`ALTER TABLE`, `RENAME TABLE`)
* **Add Column:** Added `email VARCHAR(100)` to the `Employees` table.
* **Modify Column:** Updated the `designation` column definition to `VARCHAR(100)`.
* **Drop Column:** Removed the `age` column from `Employees`.
* **Rename Column:** Renamed `hire_date` to `date_of_joining`.
* **Rename Tables:** Renamed `department` to `Departments_Info` and `location` to `Locations`.

### 4. Data & Object Cleanup (`TRUNCATE`, `DROP`)
* Cleared all rows from the `Employees` table using `TRUNCATE TABLE`.
* Removed the `Employees` table and dropped the `Employee` database using `DROP` commands.

### 5. Database Recreation with Constraints
Rebuilt the database (`Employees`) enforcing data integrity and relational rules:
* **Primary Keys (`PRIMARY KEY`):** Applied to `department_id`, `location_id`, and `employee_id`.
* **Not Null & Unique (`NOT NULL`, `UNIQUE`):** Enforced on `department_name`, `location_name`, and `employee_name`.
* **Check Constraint (`CHECK`):** Restricted employee `age` to `>= 18`.
* **Default Constraint (`DEFAULT`):** Set `hire_date` to default to `(CURRENT_DATE)`.
* **Foreign Keys (`FOREIGN KEY`):** Linked `Employees.department_id` to `department(department_id)` and `Employees.location_id` to `location(location_id)`.

---

## 💻 Tools Used
* **MySQL Server**
* **MySQL Workbench**

---

## 🚀 How to Run
1. Clone this repository or download `My SQL 1st assignment.sql`.
2. Open the `.sql` file in **MySQL Workbench** (or any MySQL client).
3. Execute the script sequentially to observe table creations, schema alterations, and final constraint-enforced database setup.
