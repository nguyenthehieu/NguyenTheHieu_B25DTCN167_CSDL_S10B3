CREATE DATABASE hospital_finance;
USE hospital_finance;

CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100) NOT NULL
);

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100) NOT NULL
);

CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10,2),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID),
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

INSERT INTO Departments 
VALUES
(1, 'Noi'),
(2, 'Ngoai'),
(3, 'Nhi');

INSERT INTO Patients 
VALUES
(1, 'Nguyen Van A'),
(2, 'Tran Thi B'),
(3, 'Le Van C');

INSERT INTO Invoices 
VALUES
(101, 1, 1, 500.00),
(102, 2, 1, 300.00),
(103, 3, 2, 1000.00);


CREATE VIEW Department_Revenue_View AS
SELECT d.Dept_Name AS department_name, COUNT(DISTINCT i.Patient_ID) AS total_patients, SUM(i.Amount) AS total_revenue
FROM Departments d
LEFT JOIN Invoices i ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_ID, d.Dept_Name;

SELECT * FROM Department_Revenue_View;

UPDATE Department_Revenue_View
SET total_revenue = 99999
WHERE department_name = 'Noi';