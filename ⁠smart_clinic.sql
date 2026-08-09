-- ========================================================
-- Smart Clinic Database System
-- Team: Mubarak, Abdulaziz, Muath, Faisal
-- Initial Setup: Database Creation & Core Tables
-- ========================================================

-- 1. Create Database
CREATE DATABASE IF NOT EXISTS smart_clinic_db;
USE smart_clinic_db;

-- 2. Create Patients Table
CREATE TABLE Patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    email VARCHAR(100) UNIQUE,
    gender ENUM('Male', 'Female') NOT NULL,
    date_of_birth DATE NOT NULL,
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 3. Create Doctors Table
CREATE TABLE Doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- 4. Create Appointments Table
CREATE TABLE Appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status ENUM('Scheduled', 'Completed', 'Cancelled') DEFAULT 'Scheduled',
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) ON DELETE CASCADE,
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id) ON DELETE CASCADE
);

--5. Create Treatments Table 
CREATE TABLE Treatments (
    treatment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    description TEXT NOT NULL,
    cost DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id) ON DELETE CASCADE
);

--6. Create Payments Table
CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL UNIQUE,
    amount DECIMAL(10, 2) NOT NULL,
    payment_date DATE NOT NULL,
    payment_method ENUM('Cash', 'Credit Card', 'Insurance') NOT NULL,
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id) ON DELETE CASCADE
);

--7. Create Medicines Table 
CREATE TABLE Medicines (
    medicine_id INT AUTO_INCREMENT PRIMARY KEY,
    medicine_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock_quantity INT NOT NULL
);


-- Disable Safe Updates for UPDATE & DELETE
SET SQL_SAFE_UPDATES = 0;

--8.  DML: Insert Records into Tables
INSERT INTO Patients (first_name, last_name, phone, email, gender, date_of_birth) VALUES
('Ahmed', 'Al-Mansoor', '0501112233', 'ahmed.m@example.com', 'Male', '1990-05-15'),
('Sara', 'Al-Otaibi', '0502223344', 'sara.o@example.com', 'Female', '1995-08-22'),
('Khaled', 'Al-Zahrani', '0503334455', 'khaled.z@example.com', 'Male', '1985-12-10'),
('Mona', 'Al-Shehri', '0504445566', 'mona.s@example.com', 'Female', '1998-03-01'),
('Omar', 'Al-Ghamdi', '0505556677', 'omar.g@example.com', 'Male', '2000-11-18');

INSERT INTO Doctors (first_name, last_name, specialization, phone, email) VALUES
('Dr. Fahad', 'Al-Harbi', 'Cardiology', '0561110000', 'fahad.harbi@clinic.com'),
('Dr. Reem', 'Al-Dossary', 'Dermatology', '0562220000', 'reem.dossary@clinic.com'),
('Dr. Abdullah', 'Al-Qahtani', 'Orthopedics', '0563330000', 'abdullah.q@clinic.com'),
('Dr. Huda', 'Al-Saeed', 'Pediatrics', '0564440000', 'huda.saeed@clinic.com'),
('Dr. Youssef', 'Al-Mutairi', 'General Practice', '0565550000', 'youssef.m@clinic.com');

INSERT INTO Appointments (patient_id, doctor_id, appointment_date, appointment_time, status) VALUES
(1, 1, '2026-09-01', '09:00:00', 'Completed'),
(2, 2, '2026-09-01', '10:30:00', 'Completed'),
(3, 3, '2026-09-02', '11:00:00', 'Scheduled'),
(4, 4, '2026-09-02', '14:00:00', 'Completed'),
(5, 5, '2026-09-03', '15:30:00', 'Cancelled');

INSERT INTO Treatments (appointment_id, description, cost) VALUES
(1, 'Electrocardiogram (ECG) & Consultation', 350.00),
(2, 'Laser Skin Treatment Session', 500.00),
(3, 'Knee Joint X-Ray and Assessment', 250.00),
(4, 'General Pediatric Checkup & Routine Vaccination', 150.00),
(5, 'Initial Consultation (Cancelled appointment check)', 0.00);

INSERT INTO Payments (appointment_id, amount, payment_date, payment_method) VALUES
(1, 350.00, '2026-09-01', 'Credit Card'),
(2, 500.00, '2026-09-01', 'Cash'),
(3, 250.00, '2026-09-02', 'Insurance'),
(4, 150.00, '2026-09-02', 'Credit Card'),
(5, 0.00, '2026-09-03', 'Cash');

INSERT INTO Medicines (medicine_name, category, price, stock_quantity) VALUES
('Panadol Extra', 'Pain Relief', 15.50, 100),
('Amoxicillin 500mg', 'Antibiotics', 45.00, 50),
('Omeprazole 20mg', 'Gastrointestinal', 32.00, 30),
('Cetanil 10mg', 'Antihistamine', 22.00, 75),
('Ibuprofen 400mg', 'Anti-inflammatory', 18.00, 120);

-- 9. Core JOIN Queries
-- Query 1: Retrieve appointment details with Patient and Doctor names
SELECT 
    a.appointment_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    d.specialization,
    a.appointment_date,
    a.appointment_time,
    a.status
FROM Appointments a
INNER JOIN Patients p ON a.patient_id = p.patient_id
INNER JOIN Doctors d ON a.doctor_id = d.doctor_id;

-- Query 2: Retrieve all patients and their appointments if available
SELECT 
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    p.phone,
    a.appointment_id,
    a.appointment_date,
    a.status
FROM Patients p
LEFT JOIN Appointments a ON p.patient_id = a.patient_id;
--  SELECT Query: Retrieve medicines with stock less than 60

SELECT 
    medicine_name, 
    category, 
    price, 
    stock_quantity 
FROM Medicines 
WHERE stock_quantity < 60;

-- Nested Query 1: Find patients with treatment cost > average
SELECT * FROM Patients 
WHERE patient_id IN (
    SELECT a.patient_id 
    FROM Appointments a
    JOIN Treatments t ON a.appointment_id = t.appointment_id
    WHERE t.cost > (SELECT AVG(cost) FROM Treatments)
);
-- Aggregate Function with GROUP BY Query: Count total appointments per doctor

SELECT 
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    d.specialization,
    COUNT(a.appointment_id) AS total_appointments
FROM Doctors d
LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.first_name, d.last_name, d.specialization;

-- Nested Query 2: Find doctors who have completed at least one appointment
SELECT first_name, last_name, specialization 
FROM Doctors 
WHERE doctor_id IN (
    SELECT DISTINCT doctor_id 
    FROM Appointments 
    WHERE status = 'Completed'
);
-- adding a TRIGGER for timestamped updates on patients

DELIMITER $$

CREATE TRIGGER update_last_modified
BEFORE UPDATE ON patients
FOR EACH ROW
BEGIN
    SET NEW.last_modified = NOW();
END;
$$

DELIMITER ;
-- UPDATE Statement: Update phone number and email for patient 1
UPDATE Patients 
SET phone = '0509998877', email = 'ahmed.new@example.com' 
WHERE patient_id = 1;

-- View Updated Patient Record
SELECT * FROM Patients WHERE patient_id = 1;

-- DELETE Statement: Remove cancelled appointments
DELETE FROM Appointments 
WHERE status = 'Cancelled';

-- a View for patient names, last names, and phone numbers.
 CREATE VIEW  view_patient_phone_numbers AS
 SELECT first_name, last_name, phone
 FROM patients;




