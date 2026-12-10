-- ============================================================================
-- Question 2: Online Course Enrollment and Analytics Management System
-- Clean, SQL script (MySQL 8.0+ / Standard SQL)
-- ============================================================================

-- Optional database setup:
-- CREATE DATABASE IF NOT EXISTS online_course_db;
-- USE online_course_db;

-- Drop existing tables/views for clean re-runs
DROP VIEW IF EXISTS student_payment_view;
DROP TABLE IF EXISTS payment;
DROP TABLE IF EXISTS enrollment;
DROP TABLE IF EXISTS course;
DROP TABLE IF EXISTS student;

-- ============================================================================
-- 1. CREATE TABLES WITH CONSTRAINTS (PK, FK, UNIQUE, CHECK)
-- ============================================================================

CREATE TABLE student (
    student_id     INT PRIMARY KEY,
    student_name   VARCHAR(100) NOT NULL,
    department     VARCHAR(50)  NOT NULL,
    email          VARCHAR(100) NOT NULL UNIQUE,
    admission_date DATE         NOT NULL
);

CREATE TABLE course (
    course_id   INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL UNIQUE,
    category    VARCHAR(50)  NOT NULL,
    course_fee  DECIMAL(10, 2) NOT NULL CHECK (course_fee >= 0)
);

CREATE TABLE enrollment (
    enrollment_id   INT PRIMARY KEY,
    student_id      INT NOT NULL,
    course_id       INT NOT NULL,
    enrollment_date DATE NOT NULL,
    status          VARCHAR(20) NOT NULL CHECK (status IN ('Active', 'Completed', 'Pending', 'Cancelled')),
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id),
    UNIQUE (student_id, course_id)
);

CREATE TABLE payment (
    payment_id     INT PRIMARY KEY,
    enrollment_id  INT NOT NULL,
    amount         DECIMAL(10, 2) NOT NULL CHECK (amount >= 0),
    payment_date   DATE NOT NULL,
    payment_status VARCHAR(20) NOT NULL CHECK (payment_status IN ('Completed', 'Pending', 'Failed')),
    FOREIGN KEY (enrollment_id) REFERENCES enrollment(enrollment_id)
);

-- ============================================================================
-- 2. INSERT SAMPLE RECORDS
-- ============================================================================

-- 12 Students (Students 11 and 12 have no enrollments to test LEFT JOIN)
INSERT INTO student (student_id, student_name, department, email, admission_date) VALUES
(1,  'Aarav Sharma',    'Computer Science',       'aarav.sharma@college.edu',    '2025-08-01'),
(2,  'Diya Nair',       'Computer Science',       'diya.nair@college.edu',       '2025-08-01'),
(3,  'Rohan Verma',     'Computer Science',     'rohan.verma@college.edu',     '2025-08-02'),
(4,  'Sneha Iyer',      'Information Technology', 'sneha.iyer@college.edu',      '2025-08-02'),
(5,  'Karthik Reddy',   'Information Technology', 'karthik.reddy@college.edu',   '2025-08-03'),
(6,  'Meera Krishnan',  'Information Technology', 'meera.krishnan@college.edu',  '2025-08-04'),
(7,  'Vikram Joshi',    'Electronics',            'vikram.joshi@college.edu',    '2025-08-04'),
(8,  'Ananya Gupta',    'Electronics',            'ananya.gupta@college.edu',    '2025-08-05'),
(9,  'Siddharth Menon', 'Electronics',            'siddharth.menon@college.edu', '2025-08-06'),
(10, 'Priya Deshmukh',  'Mechanical',             'priya.deshmukh@college.edu',  '2025-08-07'),
(11, 'Aditya Kulkarni', 'Mechanical',             'aditya.kulkarni@college.edu', '2025-08-08'),
(12, 'Neha Chatterjee', 'Computer Science',       'neha.chatterjee@college.edu', '2025-08-09');

-- 6 Courses (mix of fees inside and outside Rs. 5,000 - Rs. 20,000)
INSERT INTO course (course_id, course_name, category, course_fee) VALUES
(201, 'Java Programming',           'Software Development', 15000.00),
(202, 'SQL & Database Systems',     'Data Engineering',     12000.00),
(203, 'Cloud Computing with AWS',   'Cloud',                19500.00),
(204, 'Git & Version Control',      'DevOps',                3500.00),
(205, 'Machine Learning',           'AI & Data Science',    25000.00),
(206, 'Data Structures',            'Core CS',               8500.00);

-- 18 Enrollments (Courses 201, 202, 203 have more than 3 enrollments)
INSERT INTO enrollment (enrollment_id, student_id, course_id, enrollment_date, status) VALUES
(1001, 1,  201, '2026-01-10', 'Completed'),
(1002, 1,  202, '2026-01-12', 'Active'),
(1003, 1,  203, '2026-01-15', 'Active'),
(1004, 2,  201, '2026-01-11', 'Completed'),
(1005, 2,  202, '2026-01-14', 'Active'),
(1006, 3,  201, '2026-01-13', 'Active'),
(1007, 3,  206, '2026-01-16', 'Pending'),
(1008, 4,  202, '2026-01-14', 'Completed'),
(1009, 4,  203, '2026-01-18', 'Active'),
(1010, 4,  205, '2026-01-20', 'Active'),
(1011, 5,  201, '2026-01-15', 'Active'),
(1012, 5,  203, '2026-01-19', 'Pending'),
(1013, 6,  202, '2026-01-17', 'Active'),
(1014, 7,  201, '2026-01-18', 'Active'),
(1015, 8,  203, '2026-01-21', 'Active'),
(1016, 9,  204, '2026-01-22', 'Pending'),
(1017, 10, 206, '2026-01-23', 'Active'),
(1018, 2,  205, '2026-01-25', 'Active');

-- 16 Payment records (13 Completed, 2 Pending, 1 Failed; enrollments 1017 & 1018 have no payment yet)
INSERT INTO payment (payment_id, enrollment_id, amount, payment_date, payment_status) VALUES
(5001, 1001, 15000.00, '2026-01-10', 'Completed'),
(5002, 1002, 12000.00, '2026-01-12', 'Completed'),
(5003, 1003, 19500.00, '2026-01-15', 'Completed'),
(5004, 1004, 15000.00, '2026-01-11', 'Completed'),
(5005, 1005, 12000.00, '2026-01-14', 'Completed'),
(5006, 1006, 15000.00, '2026-01-13', 'Completed'),
(5007, 1007,  8500.00, '2026-01-16', 'Pending'),
(5008, 1008, 12000.00, '2026-01-14', 'Completed'),
(5009, 1009, 19500.00, '2026-01-18', 'Completed'),
(5010, 1010, 25000.00, '2026-01-20', 'Completed'),
(5011, 1011, 15000.00, '2026-01-15', 'Completed'),
(5012, 1012, 19500.00, '2026-01-19', 'Pending'),
(5013, 1013, 12000.00, '2026-01-17', 'Completed'),
(5014, 1014, 15000.00, '2026-01-18', 'Completed'),
(5015, 1015, 19500.00, '2026-01-21', 'Completed'),
(5016, 1016,  3500.00, '2026-01-22', 'Failed');

-- ============================================================================
-- 3. SQL QUERIES & ANALYTICS
-- ============================================================================

-- (a) Retrieve students belonging to a particular department using WHERE
SELECT student_id, student_name, department, email, admission_date
FROM student
WHERE department = 'Computer Science';

-- (b) Display courses with fees between 5,000 and 20,000 using BETWEEN
SELECT course_id, course_name, category, course_fee
FROM course
WHERE course_fee BETWEEN 5000 AND 20000
ORDER BY course_fee;

-- (c) Retrieve students enrolled in multiple courses using INNER JOIN
SELECT s.student_id, s.student_name, s.department, COUNT(e.enrollment_id) AS total_courses
FROM student s
INNER JOIN enrollment e ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_name, s.department
HAVING COUNT(e.enrollment_id) > 1
ORDER BY total_courses DESC;

-- (d) Display all students, including those not enrolled in any course, using LEFT JOIN
SELECT
    s.student_id,
    s.student_name,
    s.department,
    c.course_name,
    e.enrollment_date,
    e.status
FROM student s
LEFT JOIN enrollment e ON s.student_id = e.student_id
LEFT JOIN course c ON e.course_id = c.course_id
ORDER BY s.student_id;

-- (e) Course-wise enrollment report using GROUP BY and COUNT()
SELECT
    c.course_id,
    c.course_name,
    c.category,
    COUNT(e.enrollment_id) AS total_enrollments
FROM course c
LEFT JOIN enrollment e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name, c.category
ORDER BY total_enrollments DESC;

-- (f) Display courses having more than three enrollments using HAVING
SELECT
    c.course_id,
    c.course_name,
    COUNT(e.enrollment_id) AS total_enrollments
FROM course c
INNER JOIN enrollment e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING COUNT(e.enrollment_id) > 3;

-- (g) Calculate total revenue collected from successful payments using SUM()
SELECT SUM(amount) AS total_revenue
FROM payment
WHERE payment_status = 'Completed';

-- (h) Create a VIEW to display student name, course name, enrollment date, and payment status
CREATE VIEW student_payment_view AS
SELECT
    s.student_name,
    c.course_name,
    e.enrollment_date,
    COALESCE(p.payment_status, 'Not Paid') AS payment_status
FROM enrollment e
INNER JOIN student s ON e.student_id = s.student_id
INNER JOIN course c ON e.course_id = c.course_id
LEFT JOIN payment p ON e.enrollment_id = p.enrollment_id;

SELECT * FROM student_payment_view;

-- (i) Create an INDEX to improve student enrollment search performance
CREATE INDEX idx_enrollment_student ON enrollment(student_id);

-- (j) Identify students who have enrolled but not completed payment
SELECT
    s.student_id,
    s.student_name,
    c.course_name,
    c.course_fee,
    e.enrollment_id,
    e.enrollment_date,
    COALESCE(p.payment_status, 'Not Paid') AS payment_status
FROM enrollment e
INNER JOIN student s ON e.student_id = s.student_id
INNER JOIN course c ON e.course_id = c.course_id
LEFT JOIN payment p ON e.enrollment_id = p.enrollment_id
WHERE e.status <> 'Cancelled'
  AND (p.payment_status IS NULL OR p.payment_status <> 'Completed')
ORDER BY s.student_id;

-- ============================================================================
-- 4. TRANSACTION DEMONSTRATION (COMMIT & ROLLBACK)
-- ============================================================================

-- Transaction 1: COMMIT (both enrollment and payment succeed together)
START TRANSACTION;
INSERT INTO enrollment (enrollment_id, student_id, course_id, enrollment_date, status)
VALUES (1019, 11, 206, '2026-02-01', 'Active');

INSERT INTO payment (payment_id, enrollment_id, amount, payment_date, payment_status)
VALUES (5017, 1019, 8500.00, '2026-02-01', 'Completed');
COMMIT;

SELECT * FROM enrollment WHERE enrollment_id = 1019;

-- Transaction 2: ROLLBACK (enrollment rolled back when payment fails)
START TRANSACTION;
INSERT INTO enrollment (enrollment_id, student_id, course_id, enrollment_date, status)
VALUES (1020, 12, 201, '2026-02-02', 'Pending');

INSERT INTO payment (payment_id, enrollment_id, amount, payment_date, payment_status)
VALUES (5018, 1020, 15000.00, '2026-02-02', 'Failed');
ROLLBACK;

-- Verify rolled-back record does not exist (returns 0 rows)
SELECT * FROM enrollment WHERE enrollment_id = 1020;
