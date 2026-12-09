UNIVERSITY MANAGEMENT SYSTEM
 Complete SQL setup code (MySQL)
Run this setup section first in MySQL Workbench. It creates the database, tables, constraints and sample records.
CREATE DATABASE UniversityDB;
USE UniversityDB;

-- 1. Department
CREATE TABLE Department (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(60) NOT NULL
);

-- 2. Instructor
CREATE TABLE Instructor (
    Instructor_ID INT PRIMARY KEY,
    Instructor_Name VARCHAR(60) NOT NULL,
    Dept_ID INT NOT NULL,
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);

-- 3. Student
CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(60) NOT NULL,
    City VARCHAR(50),
    Dept_ID INT NOT NULL,
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);

-- 4. Course
CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(60) NOT NULL,
    Credits INT NOT NULL,
    Instructor_ID INT NOT NULL,
    Dept_ID INT NOT NULL,
    FOREIGN KEY (Instructor_ID) REFERENCES Instructor(Instructor_ID),
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);

-- 5. Enrollment: resolves Student <-> Course M:N
CREATE TABLE Enrollment (
    Enroll_ID INT PRIMARY KEY,
    Student_ID INT NOT NULL,
    Course_ID INT NOT NULL,
    Semester VARCHAR(20) NOT NULL,
    Grade VARCHAR(2),
    FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID),
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID),
    UNIQUE (Student_ID, Course_ID, Semester)
);

-- Insert departments
INSERT INTO Department VALUES
(1, 'Computer Science'),
(2, 'Information Technology'),
(3, 'Mechanical Engineering');

-- Insert instructors
INSERT INTO Instructor VALUES
(11, 'Dr. Mehta', 1),
(12, 'Prof. Shah', 2),
(13, 'Dr. Patel', 3);

-- Insert students
INSERT INTO Student VALUES
(101, 'Aarav', 'Vadodara', 1),
(102, 'Diya', 'Surat', 1),
(103, 'Kabir', 'Ahmedabad', 2),
(104, 'Mira', 'Vadodara', 2),
(105, 'Rohan', 'Surat', 1),
(106, 'Isha', 'Rajkot', 3),
(107, 'Vivaan', 'Vadodara', 3),
(108, 'Anaya', 'Ahmedabad', 2);

-- Insert courses
INSERT INTO Course VALUES
(201, 'Database Systems', 4, 11, 1),
(202, 'Data Structures', 4, 11, 1),
(203, 'Web Development', 3, 12, 2),
(204, 'Networking', 3, 12, 2),
(205, 'Thermodynamics', 4, 13, 3);

-- Insert enrollments
INSERT INTO Enrollment VALUES
(1, 101, 201, 'Semester 1', 'A'),
(2, 101, 202, 'Semester 1', 'B'),
(3, 102, 201, 'Semester 1', 'A'),
(4, 103, 203, 'Semester 1', 'B'),
(5, 104, 204, 'Semester 1', 'A'),

University Management System — SQL & Chen ER Diagram Page 3



(6, 105, 201, 'Semester 1', 'C'),
(7, 106, 205, 'Semester 1', 'B'),
(8, 107, 205, 'Semester 1', 'A'),
(9, 108, 203, 'Semester 1', 'A'),
(10, 102, 202, 'Semester 2', 'B');

-- Check tables
SELECT * FROM Department;
SELECT * FROM Instructor;
SELECT * FROM Student;
SELECT * FROM Course;
SELECT * FROM Enrollment;

5. GROUP BY queries
Query 1 — Count students in each department
SELECT d.Dept_Name, COUNT(*) AS Total_Students
FROM Student s
JOIN Department d ON s.Dept_ID = d.Dept_ID
GROUP BY d.Dept_ID, d.Dept_Name;

Counts the students in each department.

Query 2 — Count enrollments for each course
SELECT c.Course_Name, COUNT(e.Enroll_ID) AS Total_Enrollments
FROM Course c
LEFT JOIN Enrollment e ON c.Course_ID = e.Course_ID
GROUP BY c.Course_ID, c.Course_Name;

Counts registrations for each course; LEFT JOIN also keeps courses with zero enrollments.

Query 3 — Average course credits by department
SELECT d.Dept_Name, AVG(c.Credits) AS Average_Credits
FROM Department d
JOIN Course c ON d.Dept_ID = c.Dept_ID
GROUP BY d.Dept_ID, d.Dept_Name;

Calculates the average credit value of courses in each department.

Query 4 — Count courses taught by each instructor
SELECT i.Instructor_Name, COUNT(c.Course_ID) AS Courses_Taught
FROM Instructor i
LEFT JOIN Course c ON i.Instructor_ID = c.Instructor_ID
GROUP BY i.Instructor_ID, i.Instructor_Name;

Counts courses assigned to each instructor.

Query 5 — Count students by city
SELECT City, COUNT(*) AS Total_Students
FROM Student
GROUP BY City;

Groups student records by city.

University Management System — SQL & Chen ER Diagram Page 4



6. HAVING queries
Query 6 — Departments with more than 2 students
SELECT d.Dept_Name, COUNT(*) AS Total_Students
FROM Student s
JOIN Department d ON s.Dept_ID = d.Dept_ID
GROUP BY d.Dept_ID, d.Dept_Name
HAVING COUNT(*) > 2;

HAVING filters department groups and keeps those with more than two students.

Query 7 — Courses with more than 1 enrollment
SELECT c.Course_Name, COUNT(e.Enroll_ID) AS Total_Enrollments
FROM Course c
JOIN Enrollment e ON c.Course_ID = e.Course_ID
GROUP BY c.Course_ID, c.Course_Name
HAVING COUNT(e.Enroll_ID) > 1;

Shows courses that have been selected in more than one enrollment record.

Query 8 — Departments with at least 2 courses
SELECT d.Dept_Name, COUNT(c.Course_ID) AS Total_Courses
FROM Department d
JOIN Course c ON d.Dept_ID = c.Dept_ID
GROUP BY d.Dept_ID, d.Dept_Name
HAVING COUNT(c.Course_ID) >= 2;

Shows departments offering two or more courses.

Query 9 — Instructors teaching more than 1 course
SELECT i.Instructor_Name, COUNT(c.Course_ID) AS Courses_Taught
FROM Instructor i
JOIN Course c ON i.Instructor_ID = c.Instructor_ID
GROUP BY i.Instructor_ID, i.Instructor_Name
HAVING COUNT(c.Course_ID) > 1;

Filters instructor groups by their course count.

7. WHERE + GROUP BY + HAVING together
Question: Find courses in Semester 1 that have more than one enrolled student.
SELECT c.Course_Name,
       COUNT(e.Student_ID) AS Total_Students
FROM Course c
JOIN Enrollment e ON c.Course_ID = e.Course_ID
WHERE e.Semester = 'Semester 1'
GROUP BY c.Course_ID, c.Course_Name
HAVING COUNT(e.Student_ID) > 1
ORDER BY Total_Students DESC;

Step 1 — WHERE: Keeps only Semester 1 enrollments. Step 2 — GROUP BY: Makes one group per course. Step 3 —
HAVING: Keeps courses with more than one matching enrollment. Step 4 — ORDER BY: Sorts by enrollment count, highest first.

8. Important concepts
Concept Easy meaning

Entity A thing stored in the database, such as Student or Course.

Attribute A property of an entity, such as Student_Name or City.

Primary Key (PK) Uniquely identifies each row in a table.

Foreign Key (FK) References a key in another table and connects related tables.

Relationship A connection between entities.

Cardinality How many records can be related: 1:1, 1:N or M:N.

GROUP BY Groups rows that have the same value(s).

HAVING Filters groups, commonly using COUNT, SUM, AVG, MIN or MAX.

WHERE Filters individual rows before grouping.

JOIN Combines related rows from different tables.

SQL writing order: SELECT → FROM → JOIN → WHERE → GROUP BY → HAVING → ORDER BY.

University Management System — SQL & Chen ER Diagram Page 5



Remember: WHERE filters rows; HAVING filters groups. The Enrollment entity is the bridge table that converts the
Student–Course many-to-many relationship into two one-to-many relationships.

University Management System — SQL & Chen ER Diagram Page 6