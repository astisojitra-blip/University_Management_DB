<div align="center">

# 🎓 UniversityDB

### A MySQL practice project for managing university data

*Departments • Students • Courses • Instructors • Enrollments*

</div>

---

## 📌 Overview

**UniversityDB** is a small relational database that models a university. The script creates the database, adds sample data and runs practice queries, from basic CRUD to joins, subqueries and window functions.

## 📑 Table of Contents

- [Database Schema](#-database-schema)
- [Tables](#-tables)
- [Getting Started](#-getting-started)
- [Queries Covered](#-queries-covered)
- [All Queries with Output](#-all-queries-with-output)
- [Concepts Used](#-concepts-used)
- [Future Improvements](#-future-improvements)
- [Author](#-author)

## 🧭 Database Schema

```mermaid
erDiagram
    Departments ||--o{ Courses : offers
    Departments ||--o{ Instructors : employs
    Students ||--o{ Enrollments : makes
    Courses ||--o{ Enrollments : has

    Departments {
        int DepartmentID PK
        varchar DepartmentName
    }

    Students {
        int StudentId PK
        varchar FirstName
        varchar LastName
        varchar Email
        date BirthDate
        date EnrollmentDate
    }

    Courses {
        int CourseId PK
        varchar CourseName
        int DepartmentID FK
        int Credits
    }

    Instructors {
        int InstructorId PK
        varchar FirstName
        varchar LastName
        varchar Email
        int DepartmentID FK
        int Salary
    }

    Enrollments {
        int EnrollmentID PK
        int StudentID FK
        int CourseId FK
        date EnrollmentDate
    }
```

## 📋 Tables

| Table | Description | Initial Rows |
|---|---|:---:|
| 🏛️ `Departments` | University departments | 5 |
| 👨‍🎓 `Students` | Student details | 12 |
| 📚 `Courses` | Courses with credits and department | 9 |
| 👩‍🏫 `Instructors` | Instructor details and salary | 7 |
| 📝 `Enrollments` | Links students to courses | 20 |

## 🚀 Getting Started

**Requirements:** MySQL 8.0 or later (needed for the window function), and MySQL Workbench or the MySQL command line.

```bash
mysql -u root -p < main.sql
```

In MySQL Workbench, open `main.sql` and click ⚡ **Execute**.

> ⚠️ The script starts with `DROP DATABASE IF EXISTS UniversityDB;`, so any existing database with this name is deleted.

## 🔍 Queries Covered

| # | Query | Concept |
|:---:|---|---|
| 1 | Insert, select, update and delete records | CRUD |
| 2 | Students enrolled after 2022 | `WHERE`, `YEAR()` |
| 3 | Mathematics courses (up to 5) | `JOIN`, `LIMIT` |
| 4 | Courses with more than 5 students | `GROUP BY`, `HAVING` |
| 5 | Students in **both** SQL and Data Structures | `COUNT(DISTINCT)` |
| 6 | Students in **either** course | `IN`, `DISTINCT` |
| 7 | Average course credits | `AVG()` |
| 8 | Highest salary in Computer Science | `MAX()` |
| 9 | Enrollments per department | `LEFT JOIN` |
| 10 | Students and their courses | `INNER JOIN` |
| 11 | All students, with courses if any | `LEFT JOIN` |
| 12 | Students in courses with more than 10 students | Nested subquery |
| 13 | Enrollment year of each student | `YEAR()` |
| 14 | Instructor full names | `CONCAT()` |
| 15 | Running total of enrollments | `SUM() OVER()` |
| 16 | Label students Senior or Junior | `CASE`, `DATE_SUB()` |

## 📝 All Queries with Output

> Outputs are worked out from the sample data, with the queries run once in script order. Row order may differ in MySQL.

### 1️⃣ CRUD Operations

Add, read, change and remove records. The output is from the `SELECT`.

```sql
INSERT INTO Departments VALUES (6, 'Biotechnology');
 SELECT * FROM Departments;
UPDATE Students SET Email = 'ravi.shah@email.com' WHERE StudentID = 12;
DELETE FROM Enrollments WHERE EnrollmentID = 20;
```

<details>
<summary>📊 View output</summary>

| DepartmentID | DepartmentName |
|---|---|
| 1 | Computer Science |
| 2 | Mathematics |
| 3 | Physics |
| 4 | Chemistry |
| 5 | Information Technology |
| 6 | Biotechnology |

</details>

### 2️⃣ Students Enrolled After 2022

Filters students by enrollment year.

```sql
SELECT * FROM Students WHERE YEAR(EnrollmentDate) > 2022;
```

<details>
<summary>📊 View output</summary>

| StudentId | FirstName | LastName | Email | BirthDate | EnrollmentDate |
|---|---|---|---|---|---|
| 3 | Rahul | Patel | rahul@email.com | 2001-03-12 | 2023-08-01 |
| 4 | Priya | Shah | priya@email.com | 2000-07-20 | 2023-08-01 |
| 5 | Amit | Joshi | amit@email.com | 2002-02-10 | 2024-08-01 |
| 6 | Neha | Desai | neha@email.com | 2001-11-05 | 2024-08-01 |
| 9 | Krish | Mehta | krish@email.com | 2002-06-20 | 2023-08-01 |
| 10 | Isha | Desai | isha@email.com | 2000-09-10 | 2024-08-01 |
| 11 | Dev | Joshi | dev@email.com | 2001-12-05 | 2025-08-01 |
| 12 | Mahi | Trivedi | ravi.shah@email.com | 2002-03-18 | 2025-08-01 |

</details>

### 3️⃣ Mathematics Courses

Shows up to 5 courses of the Mathematics department.

```sql
SELECT c.* FROM Courses c
join Departments d
on c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;
```

<details>
<summary>📊 View output</summary>

| CourseId | CourseName | DepartmentID | Credits |
|---|---|---|---|
| 102 | Data Structures | 2 | 4 |
| 103 | Calculus | 2 | 3 |
| 104 | Linear Algebra | 2 | 4 |
| 105 | Statistics | 2 | 3 |
| 106 | Discrete Mathematics | 2 | 4 |

</details>

### 4️⃣ Popular Courses

Courses with more than 5 students.

```sql
SELECT c.CourseName, COUNT(e.StudentID) AS StudentCount
FROM Courses c
JOIN Enrollments e
ON c.CourseId = e.CourseId
GROUP BY c.CourseId,c.CourseName
HAVING COUNT(StudentID) > 5;
```

<details>
<summary>📊 View output</summary>

| CourseName | StudentCount |
|---|---|
| Introduction to SQL | 11 |
| Data Structures | 6 |

</details>

### 5️⃣ Students in Both Courses

Students taking SQL **and** Data Structures.

```sql
SELECT s.StudentID,s.FirstName,s.LastName
FROM Students s
JOIN Enrollments e 
ON s.StudentID = e.StudentID
JOIN Courses c
ON e.CourseId = c.CourseId
WHERE c.CourseName IN
('Introduction to SQL','Data Structures')
GROUP BY s.StudentID,s.FirstName,s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;
```

<details>
<summary>📊 View output</summary>

| StudentId | FirstName | LastName |
|---|---|---|
| 1 | John | Doe |
| 2 | Jane | Smith |
| 6 | Neha | Desai |
| 7 | Jay | Patel |
| 8 | Diya | Shah |
| 9 | Krish | Mehta |

</details>

### 6️⃣ Students in Either Course

Students taking SQL **or** Data Structures.

```sql
SELECT DISTINCT s.StudentID,s.FirstName,s.LastName 
FROM Students s
JOIN Enrollments e
ON s.StudentID = e.StudentID
JOIN Courses c
ON e.CourseId = c.CourseId
WHERE c.CourseName IN
('Introduction to SQL','Data Structures');
```

<details>
<summary>📊 View output</summary>

| StudentId | FirstName | LastName |
|---|---|---|
| 1 | John | Doe |
| 2 | Jane | Smith |
| 3 | Rahul | Patel |
| 4 | Priya | Shah |
| 5 | Amit | Joshi |
| 6 | Neha | Desai |
| 7 | Jay | Patel |
| 8 | Diya | Shah |
| 9 | Krish | Mehta |
| 10 | Isha | Desai |
| 11 | Dev | Joshi |

</details>

### 7️⃣ Average Credits

Average credits across all courses.

```sql
SELECT AVG(credits) as AvgCredits FROM Courses;
```

<details>
<summary>📊 View output</summary>

| AvgCredits |
|---|
| 3.4444 |

</details>

### 8️⃣ Highest Computer Science Salary

Top instructor salary in the department.

```sql
SELECT MAX(i.salary) as MaxSalary
FROM Instructors i
JOIN Departments d 
ON d.DepartmentID = i.DepartmentID
WHERE d.DepartmentName = 'Computer Science';
```

<details>
<summary>📊 View output</summary>

| MaxSalary |
|---|
| 90000 |

</details>

### 9️⃣ Enrollments per Department

`LEFT JOIN` keeps departments with no enrollments. A student in two courses is counted twice.

```sql
SELECT d.DepartmentName, COUNT(e.StudentID) as StudentCount
FROM Departments d
LEFT JOIN Courses c
ON d.DepartmentID = c.DepartmentID
LEFT JOIN Enrollments e
ON e.CourseId = c.CourseID
GROUP BY d.DepartmentName;
```

<details>
<summary>📊 View output</summary>

| DepartmentName | StudentCount |
|---|---|
| Biotechnology | 0 |
| Chemistry | 1 |
| Computer Science | 11 |
| Information Technology | 0 |
| Mathematics | 6 |
| Physics | 1 |

</details>

### 🔟 INNER JOIN

Only students who have a course.

```sql
SELECT s.FirstName, s.LastName,c.CourseName
FROM Students s
INNER JOIN Enrollments e 
ON e.StudentId = s.StudentID
INNER JOIN Courses c 
ON c.CourseId = e.CourseId;
```

<details>
<summary>📊 View output</summary>

| FirstName | LastName | CourseName |
|---|---|---|
| John | Doe | Introduction to SQL |
| Jane | Smith | Data Structures |
| John | Doe | Data Structures |
| Jane | Smith | Introduction to SQL |
| Rahul | Patel | Introduction to SQL |
| Priya | Shah | Introduction to SQL |
| Amit | Joshi | Introduction to SQL |
| Neha | Desai | Introduction to SQL |
| Jay | Patel | Introduction to SQL |
| Diya | Shah | Introduction to SQL |
| Krish | Mehta | Introduction to SQL |
| Isha | Desai | Introduction to SQL |
| Dev | Joshi | Introduction to SQL |
| Neha | Desai | Data Structures |
| Jay | Patel | Data Structures |
| Diya | Shah | Data Structures |
| Krish | Mehta | Data Structures |
| Isha | Desai | Physics Fundamentals |
| Dev | Joshi | Organic Chemistry |

</details>

### 1️⃣1️⃣ LEFT JOIN

All students, even those without a course.

```sql
SELECT s.FirstName,s.LastName,c.CourseName
FROM Students s
LEFT JOIN Enrollments e 
ON e.StudentID = s.StudentID
LEFT JOIN Courses c
ON c.CourseID = e.CourseId;
```

<details>
<summary>📊 View output</summary>

| FirstName | LastName | CourseName |
|---|---|---|
| John | Doe | Introduction to SQL |
| John | Doe | Data Structures |
| Jane | Smith | Introduction to SQL |
| Jane | Smith | Data Structures |
| Rahul | Patel | Introduction to SQL |
| Priya | Shah | Introduction to SQL |
| Amit | Joshi | Introduction to SQL |
| Neha | Desai | Introduction to SQL |
| Neha | Desai | Data Structures |
| Jay | Patel | Introduction to SQL |
| Jay | Patel | Data Structures |
| Diya | Shah | Introduction to SQL |
| Diya | Shah | Data Structures |
| Krish | Mehta | Introduction to SQL |
| Krish | Mehta | Data Structures |
| Isha | Desai | Introduction to SQL |
| Isha | Desai | Physics Fundamentals |
| Dev | Joshi | Introduction to SQL |
| Dev | Joshi | Organic Chemistry |
| Mahi | Trivedi | NULL |

</details>

### 1️⃣2️⃣ Nested Subquery

Students in courses that have more than 10 students.

```sql
SELECT * FROM Students 
WHERE StudentID IN (
    SELECT StudentID FROM Enrollments
    WHERE CourseID IN (
        SELECT CourseID FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(*) > 10
    )
);
```

<details>
<summary>📊 View output</summary>

| StudentId | FirstName | LastName | Email | BirthDate | EnrollmentDate |
|---|---|---|---|---|---|
| 1 | John | Doe | john.doe@email.com | 2000-01-15 | 2022-08-01 |
| 2 | Jane | Smith | jane.smith@email.com | 1999-05-25 | 2021-08-01 |
| 3 | Rahul | Patel | rahul@email.com | 2001-03-12 | 2023-08-01 |
| 4 | Priya | Shah | priya@email.com | 2000-07-20 | 2023-08-01 |
| 5 | Amit | Joshi | amit@email.com | 2002-02-10 | 2024-08-01 |
| 6 | Neha | Desai | neha@email.com | 2001-11-05 | 2024-08-01 |
| 7 | Jay | Patel | jay@email.com | 2000-04-12 | 2021-08-01 |
| 8 | Diya | Shah | diya@email.com | 2001-05-15 | 2022-08-01 |
| 9 | Krish | Mehta | krish@email.com | 2002-06-20 | 2023-08-01 |
| 10 | Isha | Desai | isha@email.com | 2000-09-10 | 2024-08-01 |
| 11 | Dev | Joshi | dev@email.com | 2001-12-05 | 2025-08-01 |

</details>

### 1️⃣3️⃣ Enrollment Year

Extracts the year from a date.

```sql
SELECT StudentID, FirstName,
    YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;
```

<details>
<summary>📊 View output</summary>

| StudentId | FirstName | EnrollmentYear |
|---|---|---|
| 1 | John | 2022 |
| 2 | Jane | 2021 |
| 3 | Rahul | 2023 |
| 4 | Priya | 2023 |
| 5 | Amit | 2024 |
| 6 | Neha | 2024 |
| 7 | Jay | 2021 |
| 8 | Diya | 2022 |
| 9 | Krish | 2023 |
| 10 | Isha | 2024 |
| 11 | Dev | 2025 |
| 12 | Mahi | 2025 |

</details>

### 1️⃣4️⃣ Instructor Full Name

Joins first and last names.

```sql
SELECT InstructorID,
       CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors;
```

<details>
<summary>📊 View output</summary>

| InstructorId | FullName |
|---|---|
| 1 | Alice Johnson |
| 2 | Bob Lee |
| 3 | David Brown |
| 4 | Emma Wilson |
| 5 | Peter Clark |
| 6 | Sara Miller |
| 7 | Michael Taylor |

</details>

### 1️⃣5️⃣ Running Total

Cumulative enrollments, course by course.

```sql
SELECT CourseID, StudentCount,
       SUM(StudentCount) OVER (ORDER BY CourseID) AS RunningTotal
FROM (
  SELECT CourseID, COUNT(StudentID) AS StudentCount
  FROM Enrollments
  GROUP BY CourseID
) AS t;
```

<details>
<summary>📊 View output</summary>

| CourseID | StudentCount | RunningTotal |
|---|---|---|
| 101 | 11 | 11 |
| 102 | 6 | 17 |
| 107 | 1 | 18 |
| 108 | 1 | 19 |

</details>

### 1️⃣6️⃣ Senior / Junior Label

Senior means enrolled more than 4 years before today, so results change with time (shown as of December 2026).

```sql
SELECT StudentID, FirstName, EnrollmentDate,
  CASE
    WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
      THEN 'Senior'
    ELSE 'Junior'
  END AS StudentLevel
FROM Students;
```

<details>
<summary>📊 View output</summary>

| StudentId | FirstName | EnrollmentDate | StudentLevel |
|---|---|---|---|
| 1 | John | 2022-08-01 | Senior |
| 2 | Jane | 2021-08-01 | Senior |
| 3 | Rahul | 2023-08-01 | Junior |
| 4 | Priya | 2023-08-01 | Junior |
| 5 | Amit | 2024-08-01 | Junior |
| 6 | Neha | 2024-08-01 | Junior |
| 7 | Jay | 2021-08-01 | Senior |
| 8 | Diya | 2022-08-01 | Senior |
| 9 | Krish | 2023-08-01 | Junior |
| 10 | Isha | 2024-08-01 | Junior |
| 11 | Dev | 2025-08-01 | Junior |
| 12 | Mahi | 2025-08-01 | Junior |

</details>

## 🧠 Concepts Used

`Primary & Foreign Keys` · `CRUD` · `Joins` · `Aggregate Functions` · `GROUP BY / HAVING` · `Subqueries` · `Window Functions` · `String & Date Functions` · `CASE`

## 🔮 Future Improvements

- Make email columns `UNIQUE` and important columns `NOT NULL`.
- Add a `UNIQUE (StudentID, CourseId)` rule to stop duplicate enrollments.
- Link instructors to the courses they teach.
- Add grades to the `Enrollments` table.

## 👤 Author

**Asti Sojitra**

---

<div align="center">

⭐ *If you found this project helpful, give it a star!* ⭐

</div>