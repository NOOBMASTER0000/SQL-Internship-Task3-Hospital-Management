-- Task 3: Writing Basic SELECT Queries on HospitalDB
-- Objective: Extract data from one or more tables using SELECT, WHERE, ORDER BY, and LIMIT clauses

USE HospitalDB;

-- 1️ Retrieve all patient records
SELECT * FROM Patients;

-- 2️ Retrieve only specific columns from the Patients table
SELECT PatientID, PatientName, Gender FROM Patients;

-- 3️ Filter patients based on gender (e.g., Female)
SELECT * FROM Patients
WHERE Gender = 'Female';

-- 4️ Find all doctors in the 'Cardiology' department
SELECT DoctorID, DoctorName, Specialty 
FROM Doctors
WHERE Specialty = 'Cardiology';

-- 5️ Retrieve appointments scheduled for a specific doctor (DoctorID = 3)
SELECT * FROM Appointments
WHERE DoctorID = 3
ORDER BY AppointmentDate DESC;

-- 6️ Find all patients whose names start with the letter 'A'
SELECT * FROM Patients
WHERE PatientName LIKE 'A%';

-- 7️ Display top 5 highest bill amounts
SELECT * FROM Bills
ORDER BY Amount DESC
LIMIT 5;

-- 8️ Retrieve patients who haven’t paid their bills
SELECT p.PatientID, p.PatientName, b.Amount, b.PaymentStatus
FROM Patients p
JOIN Bills b ON PatientID = BillID
WHERE b.PaymentStatus = 'Pending'
ORDER BY b.Amount DESC;

-- 9️ List all appointments with patient and doctor names
SELECT AppointmentID, PatientName, DoctorName, AppointmentDate
FROM Appointments a
JOIN Patients p ON a.PatientID = p.PatientID
JOIN Doctors d ON a.DoctorID = d.DoctorID
ORDER BY a.AppointmentDate;

-- 10 Retrieve distinct departments from Doctors table
SELECT DISTINCT Specialty
FROM Doctors
ORDER BY Specialty;
