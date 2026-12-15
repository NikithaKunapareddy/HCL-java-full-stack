-- Hospital database practice
-- Run this once in MySQL against a new hospital_db database.

CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;

-- Create parent tables before the tables that reference them.
CREATE TABLE department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
) ENGINE = InnoDB;

CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    department_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    specialty VARCHAR(100),
    CONSTRAINT fk_doctor_department
        FOREIGN KEY (department_id)
        REFERENCES department (department_id)
) ENGINE = InnoDB;

CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INT,
    date_of_birth DATE,
    phone VARCHAR(15),
    CONSTRAINT uk_patient_phone UNIQUE (phone),
    CONSTRAINT chk_patient_age CHECK (age IS NULL OR age >= 0)
) ENGINE = InnoDB;

CREATE TABLE appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    scheduled_at DATETIME NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    CONSTRAINT fk_appointment_patient
        FOREIGN KEY (patient_id)
        REFERENCES patient (patient_id),
    CONSTRAINT fk_appointment_doctor
        FOREIGN KEY (doctor_id)
        REFERENCES doctor (doctor_id)
) ENGINE = InnoDB;

CREATE TABLE medication (
    medication_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
) ENGINE = InnoDB;

CREATE TABLE prescription (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    medication_id INT NOT NULL,
    dosage VARCHAR(100),
    prescribed_on DATE NOT NULL,
    CONSTRAINT fk_prescription_patient
        FOREIGN KEY (patient_id)
        REFERENCES patient (patient_id),
    CONSTRAINT fk_prescription_medication
        FOREIGN KEY (medication_id)
        REFERENCES medication (medication_id)
) ENGINE = InnoDB;

-- Check the tables and their columns.
SHOW TABLES;
DESCRIBE department;
DESCRIBE doctor;
DESCRIBE patient;
DESCRIBE appointment;
DESCRIBE medication;
DESCRIBE prescription;

-- Add departments and doctors before their appointments.
INSERT INTO department (name)
VALUES
    ('Cardiology'),
    ('Neurology'),
    ('Orthopedics'),
    ('Dermatology');

INSERT INTO doctor (department_id, name, specialty)
VALUES
    (1, 'Dr. Ravi', 'Heart Specialist'),
    (2, 'Dr. Kumar', 'Brain Specialist'),
    (3, 'Dr. Priya', 'Bone Specialist'),
    (1, 'Dr. Anil', 'Cardiologist');

INSERT INTO patient (name, age, date_of_birth, phone)
VALUES
    ('Rahul', 25, '2001-03-15', '9876543210'),
    ('Nikitha', 22, '2004-06-10', '9876543211'),
    ('Arjun', 30, '1996-01-20', '9876543212'),
    ('Sneha', 28, '1998-08-12', '9876543213'),
    ('Kiran', 45, '1981-04-05', '9876543214');

INSERT INTO appointment (patient_id, doctor_id, scheduled_at, status)
VALUES
    (1, 1, '2026-12-15 10:00:00', 'Completed'),
    (2, 2, '2026-12-15 11:00:00', 'Pending'),
    (3, 3, '2026-12-16 09:00:00', 'Completed'),
    (1, 4, '2026-12-17 14:00:00', 'Pending'),
    (4, 1, '2026-12-18 12:00:00', 'Cancelled');

INSERT INTO medication (name)
VALUES
    ('Paracetamol'),
    ('Amoxicillin'),
    ('Ibuprofen'),
    ('Cetirizine');

INSERT INTO prescription (patient_id, medication_id, dosage, prescribed_on)
VALUES
    (1, 1, '500mg twice daily', '2026-12-15'),
    (2, 2, '250mg twice daily', '2026-12-15'),
    (3, 3, '200mg once daily', '2026-12-16'),
    (1, 4, '10mg once daily', '2026-12-15'),
    (4, 1, '500mg once daily', '2026-12-18');

-- Read the sample rows.
SELECT * FROM department;
SELECT * FROM doctor;
SELECT * FROM patient;
SELECT * FROM appointment;
SELECT * FROM medication;
SELECT * FROM prescription;

-- CRUD: add, read, update, then remove a temporary patient.
INSERT INTO patient (name, age, date_of_birth, phone)
VALUES ('Varun', 26, '2000-05-12', '9876500000');

SELECT name, phone
FROM patient
WHERE name = 'Varun';

UPDATE patient
SET phone = '9876500001'
WHERE name = 'Varun'
  AND phone = '9876500000';

DELETE FROM patient
WHERE name = 'Varun'
  AND phone = '9876500001';

-- WHERE, IN, BETWEEN, LIKE, sorting, and distinct values.
SELECT *
FROM patient
WHERE age > 25;

SELECT *
FROM doctor
WHERE department_id IN (1, 2);

SELECT *
FROM patient
WHERE age BETWEEN 20 AND 30;

SELECT *
FROM appointment
WHERE scheduled_at BETWEEN '2026-12-15 00:00:00' AND '2026-12-17 23:59:59';

SELECT *
FROM patient
WHERE name LIKE 'R%';

SELECT *
FROM patient
WHERE name LIKE '%a';

SELECT *
FROM patient
WHERE name LIKE '%ni%';

SELECT *
FROM patient
WHERE age > 20 AND age < 30;

SELECT *
FROM patient
WHERE age = 22 OR age = 30;

SELECT *
FROM patient
WHERE age <> 22;

SELECT *
FROM patient
ORDER BY age ASC;

SELECT *
FROM patient
ORDER BY age DESC;

SELECT DISTINCT status
FROM appointment;

SELECT *
FROM patient
LIMIT 3;

-- INNER JOIN: doctor and department names.
SELECT
    d.doctor_id,
    d.name AS doctor_name,
    dep.name AS department_name
FROM doctor AS d
INNER JOIN department AS dep
    ON dep.department_id = d.department_id;

-- LEFT JOIN keeps patients who do not have an appointment.
SELECT
    p.name AS patient_name,
    a.appointment_id,
    a.status
FROM patient AS p
LEFT JOIN appointment AS a
    ON a.patient_id = p.patient_id;

-- RIGHT JOIN keeps every department, even one without a doctor.
SELECT
    d.name AS doctor_name,
    dep.name AS department_name
FROM doctor AS d
RIGHT JOIN department AS dep
    ON dep.department_id = d.department_id;

-- MySQL has no FULL OUTER JOIN. UNION combines the two sides.
SELECT
    p.name AS patient_name,
    a.appointment_id
FROM patient AS p
LEFT JOIN appointment AS a
    ON a.patient_id = p.patient_id
UNION
SELECT
    p.name AS patient_name,
    a.appointment_id
FROM patient AS p
RIGHT JOIN appointment AS a
    ON a.patient_id = p.patient_id;

-- Bring appointment, patient, doctor, and department details together.
SELECT
    p.name AS patient_name,
    d.name AS doctor_name,
    dep.name AS department_name,
    a.scheduled_at,
    a.status
FROM appointment AS a
INNER JOIN patient AS p
    ON p.patient_id = a.patient_id
INNER JOIN doctor AS d
    ON d.doctor_id = a.doctor_id
INNER JOIN department AS dep
    ON dep.department_id = d.department_id;

-- Find the medication prescribed to each patient.
SELECT
    p.name AS patient_name,
    m.name AS medication_name,
    pr.dosage,
    pr.prescribed_on
FROM prescription AS pr
INNER JOIN patient AS p
    ON p.patient_id = pr.patient_id
INNER JOIN medication AS m
    ON m.medication_id = pr.medication_id;

-- Aggregate functions and grouping.
SELECT COUNT(*) AS total_patients
FROM patient;

SELECT COUNT(*) AS total_doctors
FROM doctor;

SELECT
    SUM(age) AS total_patient_age,
    AVG(age) AS average_patient_age,
    MIN(age) AS youngest_patient,
    MAX(age) AS oldest_patient
FROM patient;

SELECT
    department_id,
    COUNT(*) AS total_doctors
FROM doctor
GROUP BY department_id;

SELECT
    status,
    COUNT(*) AS total_appointments
FROM appointment
GROUP BY status;

-- HAVING filters grouped results; WHERE filters rows before grouping.
SELECT
    department_id,
    COUNT(*) AS total_doctors
FROM doctor
GROUP BY department_id
HAVING COUNT(*) > 1;

SELECT
    doctor_id,
    COUNT(*) AS completed_appointments
FROM appointment
WHERE status = 'Completed'
GROUP BY doctor_id
HAVING COUNT(*) >= 1
ORDER BY completed_appointments DESC;

-- A view saves a query that can be reused.
CREATE OR REPLACE VIEW patient_appointments AS
SELECT
    p.name AS patient_name,
    a.appointment_id,
    a.scheduled_at,
    a.status
FROM patient AS p
JOIN appointment AS a
    ON a.patient_id = p.patient_id;

SELECT * FROM patient_appointments;

-- Indexes can help searches; they also use storage and slow down writes.
CREATE INDEX idx_patient_name
    ON patient (name);

CREATE INDEX idx_appointment_date
    ON appointment (scheduled_at);

SHOW INDEX FROM patient;

-- Primary keys, foreign keys, UNIQUE, NOT NULL, CHECK, DEFAULT, and
-- AUTO_INCREMENT are demonstrated in the table definitions above.

-- The medical tables intentionally do not cascade deletes. For a disposable
-- demo table, a foreign key could use ON DELETE CASCADE and ON UPDATE CASCADE.
-- Avoid cascading deletion of real patient history.

-- Transactions: uncomment and run separately to practise rollback/savepoints.
-- START TRANSACTION;
-- UPDATE patient SET age = age + 1 WHERE patient_id = 1;
-- SAVEPOINT before_second_update;
-- UPDATE patient SET age = age + 1 WHERE patient_id = 2;
-- ROLLBACK TO SAVEPOINT before_second_update;
-- ROLLBACK;
-- Use COMMIT instead of the final ROLLBACK when you want to keep the changes.

-- ACID: atomicity, consistency, isolation, and durability describe reliable
-- transactions. InnoDB provides transactional behaviour for these tables.
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
SELECT @@transaction_isolation;

-- Subqueries.
SELECT *
FROM patient
WHERE age > (
    SELECT AVG(age)
    FROM patient
);

SELECT *
FROM doctor
WHERE department_id = (
    SELECT department_id
    FROM department
    WHERE name = 'Cardiology'
);

-- A CROSS JOIN returns every patient/medication combination.
SELECT
    p.name AS patient_name,
    m.name AS medication_name
FROM patient AS p
CROSS JOIN medication AS m;

-- Quick review: CREATE DATABASE, USE, CREATE TABLE, INSERT, SELECT, UPDATE,
-- DELETE, ALTER TABLE, DROP TABLE, TRUNCATE, DESC, DISTINCT, WHERE, IN,
-- BETWEEN, LIKE, ORDER BY, GROUP BY, HAVING, JOIN, CREATE VIEW, CREATE INDEX,
-- COMMIT, and ROLLBACK.
