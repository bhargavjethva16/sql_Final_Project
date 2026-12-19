CREATE DATABASE IF NOT EXISTS final_project;
USE final_project;

CREATE TABLE IF NOT EXISTS Students (
    StudentID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(69) NOT NULL,
    LastName VARCHAR(69) NOT NULL,
    Email VARCHAR(99) UNIQUE NOT NULL,
    BirthDate DATE NOT NULL,
    EnrollmentDate DATE NOT NULL
);

INSERT INTO Students (FirstName, LastName, Email, BirthDate, EnrollmentDate) VALUES
('Aarav', 'Patel', 'aarav.patel01@example.in', '2004-03-14', '2022-07-01'),
('Diya', 'Sharma', 'diya.sharma02@example.in', '2003-11-22', '2021-08-16'),
('Rohan', 'Mehta', 'rohan.mehta03@example.in', '2005-01-09', '2023-07-10'),
('Ananya', 'Nair', 'ananya.nair04@example.in', '2004-07-30', '2022-07-01'),
('Vikram', 'Singh', 'vikram.singh05@example.in', '2002-05-18', '2020-08-03'),
('Kavya', 'Reddy', 'kavya.reddy06@example.in', '2004-09-25', '2022-07-01'),
('Aditya', 'Joshi', 'aditya.joshi07@example.in', '2005-02-12', '2023-07-10'),
('Meera', 'Iyer', 'meera.iyer08@example.in', '2003-08-04', '2021-08-16'),
('Siddharth', 'Ali', 'siddharth.ali09@example.in', '2004-12-19', '2022-07-01'),
('Priya', 'Desai', 'priya.desai10@example.in', '2005-06-27', '2023-07-10'),
('Arjun', 'Verma', 'arjun.verma11@example.in', '2003-04-11', '2021-08-16'),
('Neha', 'Gupta', 'neha.gupta12@example.in', '2004-10-08', '2022-07-01'),
('Kabir', 'Malhotra', 'kabir.malhotra13@example.in', '2005-03-03', '2023-07-10'),
('Ishita', 'Bhatt', 'ishita.bhatt14@example.in', '2003-01-29', '2021-08-16'),
('Dev', 'Chauhan', 'dev.chauhan15@example.in', '2004-08-16', '2022-07-01'),
('Riya', 'Kapoor', 'riya.kapoor16@example.in', '2005-09-14', '2023-07-10'),
('Yash', 'Trivedi', 'yash.trivedi17@example.in', '2002-12-02', '2020-08-03'),
('Tanya', 'Menon', 'tanya.menon18@example.in', '2004-02-21', '2022-07-01'),
('Nikhil', 'Rao', 'nikhil.rao19@example.in', '2005-07-06', '2023-07-10'),
('Pooja', 'Shah', 'pooja.shah20@example.in', '2003-06-15', '2021-08-16');

CREATE TABLE IF NOT EXISTS Departments (
    DepartmentID INT AUTO_INCREMENT PRIMARY KEY,
    DepartmentName VARCHAR(49) NOT NULL
);

INSERT INTO Departments (DepartmentName) VALUES
('Computer Science'),
('Information Technology'),
('Electronics'),
('Mathematics'),
('Data Science');

CREATE TABLE IF NOT EXISTS Courses (
    CourseID INT AUTO_INCREMENT PRIMARY KEY,
    CourseName VARCHAR(49) NOT NULL,
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Courses (CourseName, DepartmentID, Credits) VALUES
('Data Structures and Algorithms', 1, 4),
('Operating Systems', 1, 4),
('Compiler Design', 1, 3),
('Theory of Computation', 1, 3),
('Database Management Systems', 2, 4),
('Computer Networks', 2, 4),
('Web Technologies', 2, 3),
('Cloud Computing Architecture', 2, 3),
('Digital Logic Design', 3, 4),
('Microprocessors and Microcontrollers', 3, 4),
('Signals and Systems', 3, 4),
('VLSI Circuit Design', 3, 3),
('Linear Algebra', 4, 4),
('Real Analysis', 4, 4),
('Abstract Algebra', 4, 3),
('Probability and Stochastic Processes', 4, 4),
('Statistical Inference', 5, 4),
('Machine Learning Foundations', 5, 4),
('Data Mining and Warehousing', 5, 3),
('Deep Learning', 5, 4);

CREATE TABLE IF NOT EXISTS Instructors (
    InstructorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(49) NOT NULL,
    LastName VARCHAR(49) NOT NULL,
    Email VARCHAR(99) UNIQUE NOT NULL,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Instructors (FirstName, LastName, Email, DepartmentID) VALUES
('Rajesh', 'Kulkarni', 'rajesh.kulkarni01@example.in', 1),
('Sunita', 'Deshmukh', 'sunita.deshmukh02@example.in', 1),
('Anil', 'Chatterjee', 'anil.chatterjee03@example.in', 1),
('Kavita', 'Bansal', 'kavita.bansal04@example.in', 1),
('Suresh', 'Naik', 'suresh.naik05@example.in', 2),
('Rekha', 'Pillai', 'rekha.pillai06@example.in', 2),
('Deepak', 'Agarwal', 'deepak.agarwal07@example.in', 2),
('Swati', 'Jain', 'swati.jain08@example.in', 2),
('Prakash', 'Soni', 'prakash.soni09@example.in', 3),
('Vandana', 'Mishra', 'vandana.mishra10@example.in', 3),
('Harish', 'Hegde', 'harish.hegde11@example.in', 3),
('Nandini', 'Rao', 'nandini.rao12@example.in', 3),
('Girish', 'Pathak', 'girish.pathak13@example.in', 4),
('Geeta', 'Subramanian', 'geeta.subramanian14@example.in', 4),
('Mohan', 'Dwivedi', 'mohan.dwivedi15@example.in', 4),
('Shilpa', 'Mohanty', 'shilpa.mohanty16@example.in', 4),
('Ashok', 'Pandey', 'ashok.pandey17@example.in', 5),
('Pallavi', 'Saxena', 'pallavi.saxena18@example.in', 5),
('Ramesh', 'Choudhary', 'ramesh.choudhary19@example.in', 5),
('Sneha', 'Kumari', 'sneha.kumari20@example.in', 5);

CREATE TABLE IF NOT EXISTS Enrollments (
    EnrollmentID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentDate DATE NOT NULL,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Enrollments (StudentID, CourseID, EnrollmentDate) VALUES
(1, 1, '2022-07-05'),
(1, 5, '2022-07-05'),
(2, 2, '2021-08-20'),
(2, 13, '2021-08-20'),
(3, 1, '2023-07-12'),
(3, 17, '2023-07-12'),
(4, 6, '2022-07-06'),
(4, 18, '2022-07-06'),
(5, 3, '2020-08-05'),
(5, 9, '2020-08-05'),
(6, 14, '2022-07-07'),
(6, 19, '2022-07-07'),
(7, 7, '2023-07-14'),
(7, 13, '2023-07-14'),
(8, 10, '2021-08-19'),
(8, 15, '2021-08-19'),
(9, 4, '2022-07-08'),
(10, 8, '2023-07-15'),
(11, 11, '2021-08-21'),
(12, 20, '2022-07-09');

SELECT * FROM Students WHERE YEAR(EnrollmentDate) > 2022;

SELECT * FROM Courses WHERE DepartmentID = 4 LIMIT 5;

SELECT e.EnrollmentID, s.FirstName, s.LastName, c.CourseName, e.EnrollmentDate
FROM Enrollments e
JOIN Students s ON e.StudentID = s.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseID = 4;

SELECT CourseID, COUNT(StudentID) AS Total_Students
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(StudentID) > 5;

SELECT e.EnrollmentID, s.FirstName, s.LastName, c.CourseName, e.EnrollmentDate
FROM Enrollments e
JOIN Students s ON e.StudentID = s.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseID IN (4, 5);

SELECT
    d.DepartmentID,
    d.DepartmentName,
    (
        SELECT COUNT(e.StudentID)
        FROM Enrollments e
        JOIN Courses c ON e.CourseID = c.CourseID
        WHERE c.DepartmentID = d.DepartmentID
    ) AS Number_of_Students
FROM Departments d;

SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON c.CourseID = e.CourseID;

SELECT DISTINCT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c ON c.CourseID = e.CourseID;


SELECT DISTINCT s.StudentID, s.FirstName, s.LastName, s.Email
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
WHERE e.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(DISTINCT StudentID) > 10
);


SELECT YEAR(EnrollmentDate) AS Extracted_Year FROM Students;

SELECT CONCAT(FirstName, ' ', LastName) AS Full_Name FROM Instructors;

SELECT
    EnrollmentDate,
    COUNT(StudentID) AS Daily_Count,
    SUM(COUNT(StudentID)) OVER (ORDER BY EnrollmentDate) AS Running_Total
FROM Enrollments
GROUP BY EnrollmentDate;

SELECT *,
CASE
    WHEN YEAR(CURDATE()) - YEAR(EnrollmentDate) >= 4 THEN 'SENIOR'
    ELSE 'JUNIOR'
END AS Status_of_students
FROM Students;