# Question 2 – Online Course Enrollment and Analytics Management System

A relational SQL database implementation managing student registrations, course catalog details, course enrollments, and payment tracking.

## Problem Overview

Model an online course enrollment platform using four normalized relational tables (`student`, `course`, `enrollment`, `payment`) and implement analytical queries, views, indexes, and ACID transactions.

## Concepts Covered

| Concept | How It Is Used in This Solution | Script Section |
| :--- | :--- | :--- |
| **Relational Schema & Normalization** | Separates entities into `student`, `course`, `enrollment` (junction table linking students to courses), and `payment` (tracking payment per enrollment). | [`course_enrollment_system.sql`](./course_enrollment_system.sql) (Section 1) |
| **Constraints & Data Integrity** | Enforces `PRIMARY KEY` on all tables, `FOREIGN KEY` relationships for referential integrity, `UNIQUE` on `email`, `course_name`, and `(student_id, course_id)`, plus `CHECK` constraints for non-negative fees/amounts and valid status domains. | [`course_enrollment_system.sql`](./course_enrollment_system.sql) (Section 1) |
| **Filtering (`WHERE`, `BETWEEN`, `COALESCE`)** | Filters students by `department` (`WHERE`), courses within an inclusive fee range (`BETWEEN 5000 AND 20000`), and replaces `NULL` payment statuses with `'Not Paid'` via `COALESCE`. | [`course_enrollment_system.sql`](./course_enrollment_system.sql) (Queries a, b, h, j) |
| **`INNER JOIN` vs `LEFT JOIN`** | `INNER JOIN` matches students enrolled in courses (`> 1` course check), while `LEFT JOIN` keeps all students in the result—including unenrolled students (`Aditya Kulkarni`, `Neha Chatterjee`)—and enrollments without payments. | [`course_enrollment_system.sql`](./course_enrollment_system.sql) (Queries c, d, e, j) |
| **Grouping & Aggregations (`GROUP BY`, `COUNT`, `HAVING`, `SUM`)** | `GROUP BY` + `COUNT(e.enrollment_id)` computes course-wise enrollments; `HAVING` filters grouped results (`> 3` enrollments and `> 1` courses) after aggregation; `SUM(amount)` calculates total revenue from `'Completed'` payments (`206500`). | [`course_enrollment_system.sql`](./course_enrollment_system.sql) (Queries c, e, f, g) |
| **Unpaid Enrollment Detection** | Combines `LEFT JOIN` on `payment` with `WHERE e.status <> 'Cancelled' AND (p.payment_status IS NULL OR p.payment_status <> 'Completed')` to catch pending, failed, and uninitiated payments. | [`course_enrollment_system.sql`](./course_enrollment_system.sql) (Query j) |
| **Views (`CREATE VIEW`)** | `student_payment_view` encapsulates the multi-table join across `student`, `course`, `enrollment`, and `payment` into a reusable virtual table. | [`course_enrollment_system.sql`](./course_enrollment_system.sql) (Query h) |
| **Indexes (`CREATE INDEX`)** | `idx_enrollment_student` on `enrollment(student_id)` speeds up student enrollment lookups and join operations without scanning the full table. | [`course_enrollment_system.sql`](./course_enrollment_system.sql) (Query i) |
| **Transactions & ACID (`COMMIT`, `ROLLBACK`)** | Demonstrates atomicity using `START TRANSACTION`: Transaction 1 inserts enrollment `1019` + completed payment `5017` and persists both with `COMMIT`; Transaction 2 inserts enrollment `1020` + failed payment `5018` and undoes both with `ROLLBACK`. | [`course_enrollment_system.sql`](./course_enrollment_system.sql) (Section 4) |

## Database Relationships

- **One-to-Many**: `student` (1) -> `enrollment` (N)
- **One-to-Many**: `course` (1) -> `enrollment` (N)
- **One-to-Many**: `enrollment` (1) -> `payment` (N)

## Files

- [`course_enrollment_system.sql`](./course_enrollment_system.sql) – Complete SQL script (schema, 12 students, 6 courses, 18 enrollments, 16 payments, queries, view, index, and `COMMIT` / `ROLLBACK` transactions).
- [`output.txt`](./output.txt) – Complete formatted query and transaction outputs captured from executing `course_enrollment_system.sql`.

## How to Run

In MySQL Workbench or MySQL CLI:

```sql
CREATE DATABASE IF NOT EXISTS online_course_db;
USE online_course_db;
SOURCE course_enrollment_system.sql;
```

## Sample Output Highlights

Full query results are saved in [`output.txt`](./output.txt). Summary highlights:

```text
--- (c) Students enrolled in multiple courses (INNER JOIN) ---
+------------+---------------+------------------------+---------------+
| student_id | student_name  | department             | total_courses |
+------------+---------------+------------------------+---------------+
| 1          | Aarav Sharma  | Computer Science       | 3             |
| 2          | Diya Nair     | Computer Science       | 3             |
| 4          | Sneha Iyer    | Information Technology | 3             |
| 3          | Rohan Verma   | Computer Science       | 2             |
| 5          | Karthik Reddy | Information Technology | 2             |
+------------+---------------+------------------------+---------------+

--- (f) Courses having more than three enrollments (HAVING) ---
+-----------+--------------------------+-------------------+
| course_id | course_name              | total_enrollments |
+-----------+--------------------------+-------------------+
| 201       | Java Programming         | 5                 |
| 202       | SQL & Database Systems   | 4                 |
| 203       | Cloud Computing with AWS | 4                 |
+-----------+--------------------------+-------------------+

--- (g) Total revenue collected from successful payments (SUM) ---
+---------------+
| total_revenue |
+---------------+
| 206500        |
+---------------+

--- (j) Students enrolled but not completed payment ---
+------------+-----------------+--------------------------+------------+---------------+-----------------+----------------+
| student_id | student_name    | course_name              | course_fee | enrollment_id | enrollment_date | payment_status |
+------------+-----------------+--------------------------+------------+---------------+-----------------+----------------+
| 2          | Diya Nair       | Machine Learning         | 25000      | 1018          | 2026-01-25      | Not Paid       |
| 3          | Rohan Verma     | Data Structures          | 8500       | 1007          | 2026-01-16      | Pending        |
| 5          | Karthik Reddy   | Cloud Computing with AWS | 19500      | 1012          | 2026-01-19      | Pending        |
| 9          | Siddharth Menon | Git & Version Control    | 3500       | 1016          | 2026-01-22      | Failed         |
| 10         | Priya Deshmukh  | Data Structures          | 8500       | 1017          | 2026-01-23      | Not Paid       |
+------------+-----------------+--------------------------+------------+---------------+-----------------+----------------+
```
