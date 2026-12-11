# Assessment 2 – Modern Java Programming and SQL Implementation

## Structure

```text
Assessment 2/
├── .gitignore
├── README.md
├── Question 1/
│   ├── README.md
│   ├── Student.java
│   ├── StudentAnalyticsApp.java
│   └── output.txt
└── Question 2/
    ├── README.md
    ├── course_enrollment_system.sql
    └── output.txt
```

## Questions & Key Concepts

| Folder | Title | Core Concepts Covered | Documentation & Output |
| :--- | :--- | :--- | :--- |
| **Question 1** | Student Performance Analytics and Management System | Encapsulation, Immutable Collections (`List.of`, `Map.copyOf`, `Stream.toList`), `Predicate` & Lambdas, Streams API, Method References, `mapToDouble().average()`, `Collectors.groupingBy()`, `Comparator`, `Optional`, `CompletableFuture` | [Question 1 README](./Question%201/README.md) · [output.txt](./Question%201/output.txt) |
| **Question 2** | Online Course Enrollment and Analytics Management System | Relational Schema Design, `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `CHECK`, `WHERE`, `BETWEEN`, `INNER JOIN`, `LEFT JOIN`, `GROUP BY`, `COUNT()`, `HAVING`, `SUM()`, `VIEW`, `INDEX`, `COMMIT` / `ROLLBACK` ACID Transactions | [Question 2 README](./Question%202/README.md) · [output.txt](./Question%202/output.txt) |

## Quick Run

- **Question 1 (Java)**:
  ```powershell
  cd "Question 1"
  javac Student.java StudentAnalyticsApp.java
  java StudentAnalyticsApp
  ```

- **Question 2 (SQL)**:
  Run [course_enrollment_system.sql](./Question%202/course_enrollment_system.sql) in MySQL Workbench or MySQL CLI.
