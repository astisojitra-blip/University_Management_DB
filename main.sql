
DROP DATABASE IF EXISTS UniversityDB;

CREATE DATABASE UniversityDB;

USE UniversityDB;

-- ======== TABLES =========
CREATE TABLE Departments(
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);

CREATE TABLE Students(
    StudentId INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(30),
    BirthDate DATE,
    EnrollmentDate DATE
);

CREATE TABLE Courses(
    CourseId INT PRIMARY KEY,
    CourseName VARCHAR(50),
    DepartmentID INT,
    Credits INT,
    FOREIGN  KEY (DepartmentID) REFERENCES Departments (DepartmentID)
);

CREATE TABLE Instructors(
    InstructorId INT PRIMARY KEY,
    FirstName VARCHAR(20),
    LastName VARCHAR(20),
    Email VARCHAR(25),
    DepartmentID INT,
    Salary INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments (DepartmentID)
);

CREATE TABLE Enrollments(
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseId INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentId) REFERENCES Students (StudentId),
    FOREIGN KEY (CourseId) REFERENCES Courses (CourseId)
);

-- ========= Data =========
INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Physics'),
(4, 'Chemistry'),
(5, 'Information Technology');

INSERT INTO Students VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01'),
(3, 'Rahul', 'Patel', 'rahul@email.com', '2001-03-12', '2023-08-01'),
(4, 'Priya', 'Shah', 'priya@email.com', '2000-07-20', '2023-08-01'),
(5, 'Amit', 'Joshi', 'amit@email.com', '2002-02-10', '2024-08-01'),
(6, 'Neha', 'Desai', 'neha@email.com', '2001-11-05', '2024-08-01'),
(7, 'Jay', 'Patel', 'jay@email.com', '2000-04-12', '2021-08-01'),
(8, 'Diya', 'Shah', 'diya@email.com', '2001-05-15', '2022-08-01'),
(9, 'Krish', 'Mehta', 'krish@email.com', '2002-06-20', '2023-08-01'),
(10, 'Isha', 'Desai', 'isha@email.com', '2000-09-10', '2024-08-01'),
(11, 'Dev', 'Joshi', 'dev@email.com', '2001-12-05', '2025-08-01'),
(12, 'Mahi', 'Trivedi', 'mahi@email.com', '2002-03-18', '2025-08-01');

INSERT INTO Courses VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4),
(103, 'Calculus', 2, 3),
(104, 'Linear Algebra', 2, 4),
(105, 'Statistics', 2, 3),
(106, 'Discrete Mathematics', 2, 4),
(107, 'Physics Fundamentals', 3, 3),
(108, 'Organic Chemistry', 4, 4),
(109, 'Web Development', 5, 3);

INSERT INTO Instructors VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 60000),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 75000),
(3, 'David', 'Brown', 'david@univ.com', 3, 65000),
(4, 'Emma', 'Wilson', 'emma@univ.com', 4, 70000),
(5, 'Peter', 'Clark', 'peter@univ.com', 5, 80000),
(6, 'Sara', 'Miller', 'sara@univ.com', 1, 72000),
(7, 'Michael', 'Taylor', 'michael@univ.com', 1, 90000);

INSERT INTO Enrollments VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01'),
(3, 1, 102, '2022-08-01'),
(4, 2, 101, '2021-08-01'),
(5, 3, 101, '2023-08-01'),
(6, 4, 101, '2023-08-01'),
(7, 5, 101, '2024-08-01'),
(8, 6, 101, '2024-08-01'),
(9, 7, 101, '2021-08-01'),
(10, 8, 101, '2022-08-01'),
(11, 9, 101, '2023-08-01'),
(12, 10, 101, '2024-08-01'),
(13, 11, 101, '2025-08-01'),
(14, 6, 102, '2024-08-01'),
(15, 7, 102, '2021-08-01'),
(16, 8, 102, '2022-08-01'),
(17, 9, 102, '2023-08-01'),
(18, 10, 107, '2024-08-01'),
(19, 11, 108, '2025-08-01'),
(20, 12, 109, '2025-08-01');
 

 -- ======== Queries ========
 
 -- 1. CRUD Operation 

 -- 1) INSERT
 INSERT INTO Departments VALUES (6, 'Biotechnology');

-- 2) SELECT 

 SELECT * FROM Departments;

-- 3) UPDATE
UPDATE Students SET Email = 'ravi.shah@email.com' WHERE StudentID = 12;

-- 4) DELETE

DELETE FROM Enrollments WHERE EnrollmentID = 20;

-- 2. Students enrolled after 2022

SELECT * FROM Students WHERE YEAR(EnrollmentDate) > 2022;

-- 3. Mathematics courses (limit 5)

SELECT c.* FROM Courses c
join Departments d
on c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;

-- 4. Students per course, only courses with more than 5

SELECT c.CourseName, COUNT(e.StudentID) AS StudentCount
FROM Courses c
JOIN Enrollments e
ON c.CourseId = e.CourseId
GROUP BY c.CourseId,c.CourseName
HAVING COUNT(StudentID) > 5;

-- 5. Students enrolled in BOTH courses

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

-- 6. Students enrolled in EITHER course

SELECT DISTINCT s.StudentID,s.FirstName,s.LastName 
FROM Students s
JOIN Enrollments e
ON s.StudentID = e.StudentID
JOIN Courses c
ON e.CourseId = c.CourseId
WHERE c.CourseName IN
('Introduction to SQL','Data Structures');

-- 7. Average credits of all courses

SELECT AVG(credits) as AvgCredits FROM Courses;

-- 8. Max salary, Computer Science instructors

SELECT MAX(i.salary) as MaxSalary
FROM Instructors i
JOIN Departments d 
ON d.DepartmentID = i.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

-- 9. Students enrolled in each department

SELECT d.DepartmentName, COUNT(e.StudentID) as StudentCount
FROM Departments d
LEFT JOIN Courses c
ON d.DepartmentID = c.DepartmentID
LEFT JOIN Enrollments e
ON e.CourseId = c.CourseID
GROUP BY d.DepartmentName;

-- 10. INNER JOIN: students and their courses

SELECT s.FirstName, s.LastName,c.CourseName
FROM Students s
INNER JOIN Enrollments e 
ON e.StudentId = s.StudentID
INNER JOIN Courses c 
ON c.CourseId = e.CourseId;

-- 11. LEFT JOIN: all students and their courses, if any

SELECT s.FirstName,s.LastName,c.CourseName
FROM Students s
LEFT JOIN Enrollments e 
ON e.StudentID = s.StudentID
LEFT JOIN Courses c
ON c.CourseID = e.CourseId;

-- 12. Subquery: students in courses with more than 10 students

SELECT * FROM Students 
WHERE StudentID IN (
    SELECT StudentID FROM Enrollments
    WHERE CourseID IN (
        SELECT CourseID FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(*) > 10
    )
);

-- 13. Extract year from EnrollmentDate

SELECT StudentID, FirstName,
    YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

-- 14. Instructor full name

SELECT InstructorID,
       CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors;

-- 15. Running total of students enrolled in courses

SELECT CourseID, StudentCount,
       SUM(StudentCount) OVER (ORDER BY CourseID) AS RunningTotal
FROM (
  SELECT CourseID, COUNT(StudentID) AS StudentCount
  FROM Enrollments
  GROUP BY CourseID
) AS t;

-- 16. Senior / Junior label

SELECT StudentID, FirstName, EnrollmentDate,
  CASE
    WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
      THEN 'Senior'
    ELSE 'Junior'
  END AS StudentLevel
FROM Students;