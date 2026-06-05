#DATABASE CREATION:

CREATE DATABASE NutritionClinicDB;
USE NutritionClinicDB;

#===============================================================

#TABLES WITH ALL CONSTRAINTS:

#Patients Table:

 CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    age INT CHECK (age > 0),
    gender VARCHAR(10) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    city VARCHAR(50) DEFAULT 'Chennai'
 );
 
 INSERT INTO Patients (name, age, gender, phone, city) VALUES
 ('Anita', 25, 'Female', '9876543210', 'Chennai'),
 ('Rahul', 32, 'Male', '9123456780', 'Bangalore'),
 ('Meena', 29, 'Female', '9988776655', 'Chennai'),
 ('Arjun', 40, 'Male', '9090909090', 'Hyderabad'),
 ('Divya', 35, 'Female', '9345678901', 'Chennai'),
 ('Karthik', 45, 'Male', '9555666777', 'Mumbai');
 SELECT * FROM Patients;
 DESC Patients;


#Doctors Table:

 CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    specialization VARCHAR(50),
    consultation_fee DECIMAL(10,2) CHECK (consultation_fee > 0)
 );

 INSERT INTO Doctors (name, specialization, consultation_fee) VALUES
 ('Dr. Priya', 'Clinical Nutrition', 800.00),
 ('Dr. Kumar', 'Diabetology', 1000.00),
 ('Dr. Suresh', 'Cardiology', 1200.00),
 ('Dr. Lakshmi', 'Weight Management', 900.00),
 ('Dr. Arun', 'General Physician', 700.00),
 ('Dr. Sneha', 'Pediatric Nutrition', 850.00);
 SELECT * FROM Doctors;
 DESC Doctors;


#Appointments Table (Foreign Keys):

 CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Scheduled',
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
 );
 
 INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status) VALUES
 (1, 1, '2026-02-10', 'Completed'),
 (2, 2, '2026-02-11', 'Scheduled'),
 (3, 4, '2026-02-12', 'Completed'),
 (4, 3, '2026-02-13', 'Cancelled'),
 (5, 1, '2026-02-14', 'Scheduled'),
 (6, 5, '2026-02-15', 'Completed');
 SELECT * FROM Appointments;
 DESC Appointments;


#Billing Table:

 CREATE TABLE Billing (
    bill_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
 );
 
 INSERT INTO Billing (patient_id, amount, payment_status) VALUES
 (1, 1500.00, 'Paid'),
 (2, 2000.00, 'Pending'),
 (3, 1800.00, 'Paid'),
 (4, 2200.00, 'Pending'),
 (5, 1700.00, 'Paid'),
 (6, 2500.00, 'Paid');
 SELECT * FROM Billing;
 DESC Billing;
 
#======================================================================================

#OPERATORS:
#Arithmetic Operator:

SELECT amount,amount + 100 AS UpdatedAmount FROM Billing;

#Comparison Operator:

SELECT * FROM Patients WHERE age > 30;

#Logical Operator:

SELECT * FROM Patients WHERE age > 25 AND city = 'Chennai';

#WILDCARDS (% and _):

SELECT * FROM Patients WHERE name LIKE '_a%';

#IN Operator:

SELECT * FROM Patients WHERE city IN ('Chennai', 'Mumbai');

#BETWEEN Operator:

SELECT * FROM Billing WHERE amount BETWEEN 1500 AND 2200;

#GROUP BY + ORDER BY:

SELECT payment_status, COUNT(*) 
FROM Billing
GROUP BY payment_status
ORDER BY COUNT(*) DESC;

#LIMIT & OFFSET:

SELECT * FROM Patients
LIMIT 3 OFFSET 2;

#AGGREGATE FUNCTIONS:

SELECT 
    COUNT(*) AS TotalPatients,
    AVG(age) AS AverageAge,
    MAX(age) AS OldestPatient,
    MIN(age) AS YoungestPatient
FROM Patients;

#SUBQUERY:
#Find patients whose bill amount is greater than the average bill amount.

SELECT *
FROM Patients
WHERE patient_id IN (
    SELECT patient_id
    FROM Billing
    WHERE amount > (SELECT AVG(amount) FROM Billing)
);

#JOIN:

SELECT P.name AS PatientName,
       D.name AS DoctorName,
       A.appointment_date
FROM Appointments A
INNER JOIN Patients P ON A.patient_id = P.patient_id
INNER JOIN Doctors D ON A.doctor_id = D.doctor_id;

#VIEW:
#1.CREATING A VIEW:

CREATE VIEW doctors_view AS SELECT name, specialization FROM doctors;
SELECT * FROM doctors_view;
UPDATE doctors_view SET name="Dr.Nivetha" WHERE specialization="Clinical Nutrition";
SELECT * FROM doctors;

#STORED PROCEDURE (With Argument):

DELIMITER //
CREATE PROCEDURE GetPatientsByCity(IN cityName VARCHAR(50))
BEGIN
    SELECT * FROM Patients
    WHERE city = cityName;
END //
DELIMITER ;
CALL GetPatientsByCity('Chennai');


#FUNCTION:

DELIMITER //
CREATE FUNCTION GetTotalPatients()
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE total INT;
    SELECT COUNT(*) INTO total FROM Patients;
    RETURN total;
END //
DELIMITER ;
SELECT GetTotalPatients() AS TotalPatients;


#TRIGGER:
SELECT * FROM patients;
SELECT * FROM billing;

CREATE TRIGGER before_patient_insert
BEFORE INSERT ON Patients
FOR EACH ROW
SET NEW.city = UPPER(NEW.city);
SHOW TRIGGERS;
INSERT INTO Patients (name, age, gender, phone, city)
VALUES ('Riya', 27, 'Female', '9998887776', 'chennai');
SELECT name, city FROM Patients WHERE name = 'Riya';

CREATE TRIGGER before_billing_update
BEFORE UPDATE ON Billing
FOR EACH ROW
SET NEW.amount = NEW.amount + 100;
SELECT bill_id, amount 
FROM Billing 
WHERE bill_id = 1;
UPDATE Billing
SET amount = 2000
WHERE bill_id = 1;
SELECT bill_id, amount 
FROM Billing 
WHERE bill_id = 1;































