# NutritionClinicDB

A MySQL-based Database Management System designed to manage patient records, doctor information, appointments, and billing operations in a nutrition clinic.

---

## Project Overview

NutritionClinicDB is a relational database project developed using MySQL to streamline clinic management activities. The system stores and manages patient information, doctor details, appointment scheduling, and billing records while demonstrating fundamental and advanced SQL concepts.

The project was built to gain hands-on experience with database design, relational data modeling, query writing, data integrity, and database automation.

---

## Problem Statement

Managing patient records, doctor details, appointment schedules, and billing information manually can lead to data redundancy, inconsistencies, and inefficient record management.

The objective of this project is to design and implement a centralized relational database system that allows efficient storage, retrieval, and management of clinic data while ensuring data accuracy and consistency.

---

## Solution

NutritionClinicDB provides a structured database solution that:

- Maintains patient records.
- Stores doctor information and specializations.
- Tracks appointments between patients and doctors.
- Manages billing and payment records.
- Automates business logic using triggers.
- Supports advanced querying through joins, views, subqueries, stored procedures, and functions.

---

## Technologies Used

- MySQL
- MySQL Workbench

---

## Database Schema

### Patients

Stores patient information.

| Column | Description |
|----------|-------------|
| patient_id | Primary Key |
| name | Patient Name |
| age | Patient Age |
| gender | Gender |
| phone | Contact Number |
| city | Patient City |

---

### Doctors

Stores doctor details.

| Column | Description |
|----------|-------------|
| doctor_id | Primary Key |
| name | Doctor Name |
| specialization | Area of Expertise |
| consultation_fee | Consultation Charge |

---

### Appointments

Manages appointments between patients and doctors.

| Column | Description |
|----------|-------------|
| appointment_id | Primary Key |
| patient_id | Foreign Key |
| doctor_id | Foreign Key |
| appointment_date | Appointment Date |
| status | Appointment Status |

---

### Billing

Stores billing and payment information.

| Column | Description |
|----------|-------------|
| bill_id | Primary Key |
| patient_id | Foreign Key |
| amount | Bill Amount |
| payment_status | Payment Status |

---

## ER Diagram

```text
Patients
   |
   | 1:M
   |
Appointments
   |
   | M:1
   |
Doctors

Patients
   |
   | 1:M
   |
Billing
```

---

## SQL Concepts Implemented

### Database Commands

- CREATE DATABASE
- USE DATABASE

### Table Operations

- CREATE TABLE
- PRIMARY KEY
- FOREIGN KEY
- UNIQUE
- NOT NULL
- CHECK
- DEFAULT

### CRUD Operations

- INSERT
- SELECT
- UPDATE
- DELETE

### Operators

- Arithmetic Operators
- Comparison Operators
- Logical Operators
- Wildcard Operators
- IN Operator
- BETWEEN Operator

### Aggregate Functions

- COUNT()
- AVG()
- MAX()
- MIN()

### Data Retrieval Techniques

- GROUP BY
- ORDER BY
- LIMIT
- OFFSET

### Subqueries

Used with:

- SELECT
- INSERT
- UPDATE
- DELETE

Example:

Finding patients whose billing amount exceeds the average billing amount.

---

### Joins

Implemented:

- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL JOIN
- SELF JOIN
- CROSS JOIN

---

### Views

Implemented:

- CREATE VIEW
- UPDATE VIEW
- DELETE FROM VIEW
- DROP VIEW

Example:

```sql
CREATE VIEW doctors_view AS
SELECT name, specialization
FROM doctors;
```

---

### Stored Procedures

Implemented parameterized stored procedures.

Example:

```sql
CALL GetPatientsByCity('Chennai');
```

---

### Functions

Implemented reusable SQL functions.

Example:

```sql
SELECT GetTotalPatients();
```

---

### Triggers

#### Before Insert Trigger

Automatically converts city names to uppercase before inserting a patient record.

#### Before Update Trigger

Automatically increases billing amount by ₹100 before updating billing records.

---

## Sample Features Demonstrated

✔ Patient Management

✔ Doctor Management

✔ Appointment Scheduling

✔ Billing Management

✔ Advanced SQL Queries

✔ Data Integrity Constraints

✔ Business Logic Automation

---

## Learning Outcomes

Through this project, I gained practical experience in:

- Relational Database Design
- SQL Query Optimization
- Constraint Management
- Database Relationships
- Stored Procedures
- User Defined Functions
- Trigger Implementation
- Data Consistency and Integrity

---

## Future Enhancements

- Diet Plan Management Module
- Nutrition Tracking
- User Authentication
- Web-Based Interface using Java Full Stack
- Report Generation Dashboard

---

## Project Files

📊 [Project Presentation (PPT)](https://github.com/kiruthika-citharanjan/NutritionClinicDB/blob/main/SQL%20DB-PROJECT.pptx)

📄 [SQL Script](https://github.com/kiruthika-citharanjan/NutritionClinicDB/blob/main/Sql%20Project.sql)

---

## Author

### Kiruthika Citharanjan

Aspiring Full Stack Developer

Skills:
- SQL
- Java
- JDBC
- Spring Boot
- React
- MySQL

---

## Project Status

Completed ✅
