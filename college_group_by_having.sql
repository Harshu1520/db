COLLEGE STUDENT MANAGEMENT SYSTEM
Complete SQL setup code
Run this section first in MySQL Workbench. It creates the database, tables and sample records.

CREATE DATABASE CollegeDB;
USE CollegeDB;

-- 1. Department table
CREATE TABLE Department (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50) NOT NULL
);

-- 2. Student table
CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    City VARCHAR(50),
    Dept_ID INT NOT NULL,
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);

-- 3. Marks table: one row per student's subject result
CREATE TABLE Marks (
    Mark_ID INT PRIMARY KEY,
    Student_ID INT NOT NULL,
    Subject VARCHAR(50) NOT NULL,
    Marks INT NOT NULL,
    FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID),
    CHECK (Marks BETWEEN 0 AND 100)
);

-- 4. Department records
INSERT INTO Department (Dept_ID, Dept_Name) VALUES
(1, 'IT'),
(2, 'Computer Science'),
(3, 'Mechanical');

-- 5. Student records
INSERT INTO Student (Student_ID, Name, City, Dept_ID) VALUES
(101, 'Rahul', 'Surat', 1),
(102, 'Aman', 'Vadodara', 2),
(103, 'Priya', 'Surat', 1),
(104, 'Neha', 'Ahmedabad', 2),
(105, 'Raj', 'Surat', 1),
(106, 'Simran', 'Vadodara', 2),
(107, 'Arjun', 'Ahmedabad', 3),
(108, 'Riya', 'Surat', 3);

-- 6. Marks records
INSERT INTO Marks (Mark_ID, Student_ID, Subject, Marks) VALUES
(1, 101, 'DBMS', 85),
(2, 102, 'DBMS', 75),
(3, 103, 'DBMS', 90),
(4, 104, 'DBMS', 65),
(5, 105, 'DBMS', 70),
(6, 106, 'DBMS', 80),
(7, 107, 'DBMS', 95),
(8, 108, 'DBMS', 60);

-- Check the inserted data
SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Marks;

5. GROUP BY queries
Query 1 — Count students in each department
SELECT d.Dept_Name, COUNT(*) AS Total_Students
FROM Student s
JOIN Department d ON s.Dept_ID = d.Dept_ID
GROUP BY d.Dept_ID, d.Dept_Name;

Groups students by department and counts the rows in each group.

Query 2 — Average marks in each department
SELECT d.Dept_Name, AVG(m.Marks) AS Average_Marks

College Student Management System — SQL & ER Diagram Page 2



FROM Student s
JOIN Department d ON s.Dept_ID = d.Dept_ID
JOIN Marks m ON s.Student_ID = m.Student_ID
GROUP BY d.Dept_ID, d.Dept_Name;

Joins the three tables, then calculates each department's average marks.

Query 3 — Highest marks in each department
SELECT d.Dept_Name, MAX(m.Marks) AS Highest_Marks
FROM Student s
JOIN Department d ON s.Dept_ID = d.Dept_ID
JOIN Marks m ON s.Student_ID = m.Student_ID
GROUP BY d.Dept_ID, d.Dept_Name;

MAX() returns the highest marks in each department.

Query 4 — Lowest marks in each department
SELECT d.Dept_Name, MIN(m.Marks) AS Lowest_Marks
FROM Student s
JOIN Department d ON s.Dept_ID = d.Dept_ID
JOIN Marks m ON s.Student_ID = m.Student_ID
GROUP BY d.Dept_ID, d.Dept_Name;

MIN() returns the lowest marks in each department.

Query 5 — Total marks in each department
SELECT d.Dept_Name, SUM(m.Marks) AS Total_Marks
FROM Student s
JOIN Department d ON s.Dept_ID = d.Dept_ID
JOIN Marks m ON s.Student_ID = m.Student_ID
GROUP BY d.Dept_ID, d.Dept_Name;

SUM() adds all marks in each department.

College Student Management System — SQL & ER Diagram Page 3



6. HAVING queries
Query 6 — Departments with more than 2 students
SELECT d.Dept_Name, COUNT(*) AS Total_Students
FROM Student s
JOIN Department d ON s.Dept_ID = d.Dept_ID
GROUP BY d.Dept_ID, d.Dept_Name
HAVING COUNT(*) > 2;

HAVING filters the groups after GROUP BY. Only departments with more than two students remain.

Query 7 — Departments with average marks greater than 75
SELECT d.Dept_Name, AVG(m.Marks) AS Average_Marks
FROM Student s
JOIN Department d ON s.Dept_ID = d.Dept_ID
JOIN Marks m ON s.Student_ID = m.Student_ID
GROUP BY d.Dept_ID, d.Dept_Name
HAVING AVG(m.Marks) > 75;

Only departments whose average marks are above 75 are displayed.

Query 8 — Departments where the highest mark is greater than 90
SELECT d.Dept_Name, MAX(m.Marks) AS Highest_Marks
FROM Student s
JOIN Department d ON s.Dept_ID = d.Dept_ID
JOIN Marks m ON s.Student_ID = m.Student_ID
GROUP BY d.Dept_ID, d.Dept_Name
HAVING MAX(m.Marks) > 90;

Only departments with a group maximum above 90 are displayed.

Query 9 — Departments with total marks greater than 200
SELECT d.Dept_Name, SUM(m.Marks) AS Total_Marks
FROM Student s
JOIN Department d ON s.Dept_ID = d.Dept_ID
JOIN Marks m ON s.Student_ID = m.Student_ID
GROUP BY d.Dept_ID, d.Dept_Name
HAVING SUM(m.Marks) > 200;

Only departments whose summed marks exceed 200 are displayed.

7. WHERE + GROUP BY + HAVING together
Question: Find departments where students scored more than 70 and where more than one student meets that condition.

SELECT d.Dept_Name,
       COUNT(*) AS Students_Above_70,
       AVG(m.Marks) AS Average_Marks
FROM Student s
JOIN Department d ON s.Dept_ID = d.Dept_ID
JOIN Marks m ON s.Student_ID = m.Student_ID
WHERE m.Marks > 70
GROUP BY d.Dept_ID, d.Dept_Name
HAVING COUNT(*) > 1
ORDER BY Average_Marks DESC;

How it works: WHERE first removes marks of 70 or below. GROUP BY then creates department groups. HAVING keeps
only groups with more than one qualifying student. ORDER BY sorts the final groups by average marks.

8. Key concepts and reminders
Concept Simple meaning

Entity A real-world thing represented in the database, such as Student.

Attribute A property of an entity, such as Name or City.

Primary key (PK) A column (or set of columns) that uniquely identifies a row.

Foreign key (FK) A column that references a key in another table.

Relationship A connection between entities.

College Student Management System — SQL & ER Diagram Page 4



Concept Simple meaning

GROUP BY Combines rows with the same grouping value(s).

HAVING Filters groups, often using aggregate functions.

WHERE Filters individual rows before grouping.

JOIN Combines related rows from multiple tables.

SQL clause order (writing): SELECT → FROM → JOIN → WHERE → GROUP BY → HAVING → ORDER BY.

Important distinction: WHERE filters rows; HAVING filters groups. Use GROUP BY when you want one summary row
per group.

College Student Management System — SQL & ER Diagram Page 5