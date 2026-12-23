DROP TABLE IF EXISTS Billing CASCADE;
DROP TABLE IF EXISTS Prescription CASCADE;
DROP TABLE IF EXISTS Appointment CASCADE;
DROP TABLE IF EXISTS Doctor CASCADE;
DROP TABLE IF EXISTS Patient CASCADE;

CREATE TABLE Patient (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    phone VARCHAR(15) UNIQUE
);

CREATE TABLE Doctor (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(80) NOT NULL
);

CREATE TABLE Appointment (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL REFERENCES Patient(patient_id),
    doctor_id INT NOT NULL REFERENCES Doctor(doctor_id),
    appointment_date TIMESTAMP NOT NULL,
    status VARCHAR(20) DEFAULT 'Scheduled'
        CHECK (status IN ('Scheduled', 'Completed', 'Cancelled'))
);

CREATE TABLE Prescription (
    prescription_id INT PRIMARY KEY,
    appointment_id INT NOT NULL REFERENCES Appointment(appointment_id),
    medicine_name VARCHAR(100) NOT NULL,
    dosage VARCHAR(80)
);

CREATE TABLE Billing (
    bill_id INT PRIMARY KEY,
    appointment_id INT NOT NULL REFERENCES Appointment(appointment_id),
    amount NUMERIC(10,2) NOT NULL CHECK (amount >= 0),
    payment_status VARCHAR(20) DEFAULT 'Pending'
        CHECK (payment_status IN ('Pending', 'Paid'))
);

INSERT INTO Patient VALUES
(1, 'Rohan Patel', '2004-05-12', '9876500001'),
(2, 'Neha Singh', '2003-09-21', '9876500002');

INSERT INTO Doctor VALUES
(11, 'Dr. Amit Rao', 'General Physician'),
(12, 'Dr. Sana Khan', 'Dentist');

INSERT INTO Appointment VALUES
(101, 1, 11, '2026-12-20 10:00:00', 'Completed'),
(102, 2, 12, '2026-12-21 11:30:00', 'Scheduled');

INSERT INTO Prescription VALUES
(201, 101, 'Medicine A', 'As prescribed by doctor');

INSERT INTO Billing VALUES
(301, 101, 500.00, 'Paid'),
(302, 102, 700.00, 'Pending');

SELECT * FROM Patient;
SELECT * FROM Doctor;
SELECT * FROM Appointment;
SELECT * FROM Prescription;
SELECT * FROM Billing;
