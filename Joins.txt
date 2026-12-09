-- =========================================
-- 1. CREATE DATABASE
-- =========================================

CREATE DATABASE UniversityDB;

USE UniversityDB;


-- =========================================
-- 2. CREATE TABLES
-- =========================================

CREATE TABLE Department (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50)
);

CREATE TABLE Instructor (
    Instructor_ID INT PRIMARY KEY,
    Instructor_Name VARCHAR(50),
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);

CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    City VARCHAR(50),
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);

CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(50),
    Credits INT,
    Instructor_ID INT,
    Dept_ID INT,
    FOREIGN KEY (Instructor_ID) REFERENCES Instructor(Instructor_ID),
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);

CREATE TABLE Enrollment (
    Enroll_ID INT PRIMARY KEY,
    Student_ID INT,
    Course_ID INT,
    Semester VARCHAR(20),
    Grade VARCHAR(5),
    FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID),
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID)
);


-- =========================================
-- 3. INSERT DATA INTO DEPARTMENT
-- =========================================

INSERT INTO Department VALUES
(1, 'Computer Science'),
(2, 'Information Technology'),
(3, 'Mechanical'),
(4, 'Civil'),
(5, 'Electronics');


-- =========================================
-- 4. INSERT DATA INTO INSTRUCTOR
-- =========================================

INSERT INTO Instructor VALUES
(101, 'Amit Sharma', 1),
(102, 'Priya Patel', 2),
(103, 'Raj Mehta', 3),
(104, 'Neha Shah', 4),
(105, 'Karan Joshi', 5);


-- =========================================
-- 5. INSERT DATA INTO STUDENT
-- =========================================

INSERT INTO Student VALUES
(201, 'Rahul', 'Vadodara', 1),
(202, 'Priya', 'Ahmedabad', 2),
(203, 'Aman', 'Surat', 1),
(204, 'Sneha', 'Vadodara', 3),
(205, 'Rohan', 'Rajkot', 2),
(206, 'Kavya', 'Surat', 4),
(207, 'Arjun', 'Ahmedabad', 3),
(208, 'Meera', 'Vadodara', 5),
(209, 'Jay', 'Rajkot', 1),
(210, 'Anjali', 'Surat', 2);


-- =========================================
-- 6. INSERT DATA INTO COURSE
-- =========================================

INSERT INTO Course VALUES
(301, 'DBMS', 4, 101, 1),
(302, 'Operating System', 3, 101, 1),
(303, 'Networking', 3, 102, 2),
(304, 'Web Development', 4, 102, 2),
(305, 'Thermodynamics', 3, 103, 3),
(306, 'Machine Design', 4, 103, 3),
(307, 'Structural Engineering', 4, 104, 4),
(308, 'Digital Electronics', 3, 105, 5);


-- =========================================
-- 7. INSERT DATA INTO ENROLLMENT
-- =========================================

INSERT INTO Enrollment VALUES
(401, 201, 301, 'Sem 1', 'A'),
(402, 202, 303, 'Sem 1', 'B'),
(403, 203, 301, 'Sem 1', 'A'),
(404, 204, 305, 'Sem 1', 'B'),
(405, 205, 304, 'Sem 2', 'A'),
(406, 206, 307, 'Sem 2', 'B'),
(407, 207, 306, 'Sem 2', 'A'),
(408, 208, 308, 'Sem 2', 'A'),
(409, 209, 302, 'Sem 1', 'B'),
(410, 210, 303, 'Sem 2', 'A'),
(411, 201, 302, 'Sem 2', 'A'),
(412, 202, 304, 'Sem 2', 'B'),
(413, 203, 302, 'Sem 2', 'A'),
(414, 204, 306, 'Sem 2', 'B'),
(415, 205, 303, 'Sem 1', 'A');


-- =========================================
-- 8. JOIN QUERIES
-- =========================================

-- 1. Display students with their department names

SELECT
    Student.Student_ID,
    Student.Student_Name,
    Department.Dept_Name
FROM Student
INNER JOIN Department
ON Student.Dept_ID = Department.Dept_ID;


-- 2. Display instructors with their department names

SELECT
    Instructor.Instructor_Name,
    Department.Dept_Name
FROM Instructor
INNER JOIN Department
ON Instructor.Dept_ID = Department.Dept_ID;


-- 3. Display courses with instructor names

SELECT
    Course.Course_Name,
    Instructor.Instructor_Name
FROM Course
INNER JOIN Instructor
ON Course.Instructor_ID = Instructor.Instructor_ID;


-- 4. Display student names and their enrolled courses

SELECT
    Student.Student_Name,
    Course.Course_Name
FROM Student
INNER JOIN Enrollment
ON Student.Student_ID = Enrollment.Student_ID
INNER JOIN Course
ON Enrollment.Course_ID = Course.Course_ID;


-- 5. Display student, course, and grade

SELECT
    Student.Student_Name,
    Course.Course_Name,
    Enrollment.Grade
FROM Student
INNER JOIN Enrollment
ON Student.Student_ID = Enrollment.Student_ID
INNER JOIN Course
ON Enrollment.Course_ID = Course.Course_ID;


-- 6. Display all departments and their students

SELECT
    Department.Dept_Name,
    Student.Student_Name
FROM Department
LEFT JOIN Student
ON Department.Dept_ID = Student.Dept_ID;


-- 7. Display all courses and their instructors

SELECT
    Course.Course_Name,
    Instructor.Instructor_Name
FROM Course
LEFT JOIN Instructor
ON Course.Instructor_ID = Instructor.Instructor_ID;


-- =========================================
-- 9. GROUP BY QUERIES
-- =========================================

-- 8. Count students in each department

SELECT
    Department.Dept_Name,
    COUNT(Student.Student_ID) AS Total_Students
FROM Department
LEFT JOIN Student
ON Department.Dept_ID = Student.Dept_ID
GROUP BY Department.Dept_ID, Department.Dept_Name;


-- 9. Count courses in each department

SELECT
    Department.Dept_Name,
    COUNT(Course.Course_ID) AS Total_Courses
FROM Department
LEFT JOIN Course
ON Department.Dept_ID = Course.Dept_ID
GROUP BY Department.Dept_ID, Department.Dept_Name;


-- 10. Count students from each city

SELECT
    City,
    COUNT(Student_ID) AS Total_Students
FROM Student
GROUP BY City;


-- 11. Count enrolled students in each course

SELECT
    Course.Course_Name,
    COUNT(DISTINCT Enrollment.Student_ID) AS Total_Students
FROM Course
LEFT JOIN Enrollment
ON Course.Course_ID = Enrollment.Course_ID
GROUP BY Course.Course_ID, Course.Course_Name;


-- 12. Calculate average credits in each department

SELECT
    Department.Dept_Name,
    AVG(Course.Credits) AS Average_Credits
FROM Department
INNER JOIN Course
ON Department.Dept_ID = Course.Dept_ID
GROUP BY Department.Dept_ID, Department.Dept_Name;


-- 13. Count enrollments in each semester

SELECT
    Semester,
    COUNT(Enroll_ID) AS Total_Enrollments
FROM Enrollment
GROUP BY Semester;


-- =========================================
-- 10. HAVING QUERIES
-- =========================================

-- 14. Display departments having more than 2 students

SELECT
    Department.Dept_Name,
    COUNT(Student.Student_ID) AS Total_Students
FROM Department
INNER JOIN Student
ON Department.Dept_ID = Student.Dept_ID
GROUP BY Department.Dept_ID, Department.Dept_Name
HAVING COUNT(Student.Student_ID) > 2;


-- 15. Display courses having more than 1 enrollment

SELECT
    Course.Course_Name,
    COUNT(Enrollment.Enroll_ID) AS Total_Enrollments
FROM Course
INNER JOIN Enrollment
ON Course.Course_ID = Enrollment.Course_ID
GROUP BY Course.Course_ID, Course.Course_Name
HAVING COUNT(Enrollment.Enroll_ID) > 1;


-- 16. Display cities having more than 2 students

SELECT
    City,
    COUNT(Student_ID) AS Total_Students
FROM Student
GROUP BY City
HAVING COUNT(Student_ID) > 2;


-- 17. Display departments having average course credits greater than 3

SELECT
    Department.Dept_Name,
    AVG(Course.Credits) AS Average_Credits
FROM Department
INNER JOIN Course
ON Department.Dept_ID = Course.Dept_ID
GROUP BY Department.Dept_ID, Department.Dept_Name
HAVING AVG(Course.Credits) > 3;


-- 18. Display semesters having more than 5 enrollments

SELECT
    Semester,
    COUNT(Enroll_ID) AS Total_Enrollments
FROM Enrollment
GROUP BY Semester
HAVING COUNT(Enroll_ID) > 5;


-- =========================================
-- 11. JOIN + GROUP BY + HAVING
-- =========================================

-- 19. Display departments having more than 2 enrolled students

SELECT
    Department.Dept_Name,
    COUNT(DISTINCT Enrollment.Student_ID) AS Total_Students
FROM Department
INNER JOIN Course
ON Department.Dept_ID = Course.Dept_ID
INNER JOIN Enrollment
ON Course.Course_ID = Enrollment.Course_ID
GROUP BY Department.Dept_ID, Department.Dept_Name
HAVING COUNT(DISTINCT Enrollment.Student_ID) > 2;


-- 20. Display instructors teaching more than 1 course

SELECT
    Instructor.Instructor_Name,
    COUNT(Course.Course_ID) AS Total_Courses
FROM Instructor
INNER JOIN Course
ON Instructor.Instructor_ID = Course.Instructor_ID
GROUP BY Instructor.Instructor_ID, Instructor.Instructor_Name
HAVING COUNT(Course.Course_ID) > 1;