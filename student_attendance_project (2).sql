
-- Student Attendance Management System - SQL Project Work

-- Create Database
CREATE DATABASE student_attendance_db;

USE student_attendance_db;

-- Students Table
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    roll_number VARCHAR(20),
    department VARCHAR(50),
    year INT
);

-- Attendance Table
CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    date DATE,
    status VARCHAR(10),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- Insert Sample Students
INSERT INTO students (full_name, roll_number, department, year) VALUES
('Roshni Lode', 'EC123', 'Electronics & Computer', 4),
('Amit Kumar', 'EC124', 'Electronics & Computer', 4);

-- Mark Attendance
INSERT INTO attendance (student_id, date, status) VALUES
(1, '2025-01-10', 'Present'),
(2, '2025-01-10', 'Absent');

-- Query: Get attendance report
SELECT s.full_name, s.roll_number, a.date, a.status
FROM students s
JOIN attendance a ON s.student_id = a.student_id;
