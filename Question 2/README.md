# Question 2 – Online Course Enrollment and Analytics Management System

A clean, easy-to-read SQL implementation covering schema design, sample data, joins, aggregations, views, indexes, and transactions.

## File

- `course_enrollment_system.sql` – Complete SQL script containing:
  1. Table definitions (`student`, `course`, `enrollment`, `payment`) with Primary Keys, Foreign Keys, `UNIQUE`, and `CHECK` constraints.
  2. Sample dataset (12 students, 6 courses, 18 enrollments, 16 payments).
  3. All required queries (`WHERE`, `BETWEEN`, `INNER JOIN`, `LEFT JOIN`, `GROUP BY`, `COUNT()`, `HAVING`, `SUM()`, unpaid enrollment query).
  4. `CREATE VIEW` (`student_payment_view`), `CREATE INDEX` (`idx_enrollment_student`), and `COMMIT` / `ROLLBACK` transaction demonstrations.

## How to Run

In MySQL Workbench or MySQL CLI:

```sql
CREATE DATABASE IF NOT EXISTS online_course_db;
USE online_course_db;
SOURCE course_enrollment_system.sql;
```
