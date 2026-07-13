-- ==========================================
-- CREATE DATABASE
-- ==========================================
CREATE DATABASE CourseEnrollmentDB;
USE CourseEnrollmentDB;

-- ==========================================
-- CREATE TABLES
-- ==========================================

CREATE TABLE Student (
    StudentID   VARCHAR(10) PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Email       VARCHAR(100) NOT NULL
);

CREATE TABLE Course (
    CourseID   VARCHAR(10) PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL
);

CREATE TABLE Teacher (
    TeacherID   VARCHAR(10) PRIMARY KEY,
    TeacherName VARCHAR(100) NOT NULL
);

CREATE TABLE Department (
    DepartmentID   VARCHAR(10) PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL
);

CREATE TABLE Classroom (
    RoomID     VARCHAR(10) PRIMARY KEY,
    RoomNumber VARCHAR(20) NOT NULL,
    Capacity   INT NOT NULL
);

CREATE TABLE Enrollment (
    EnrollmentID VARCHAR(10) PRIMARY KEY,
    StudentID    VARCHAR(10) NOT NULL,
    CourseID     VARCHAR(10) NOT NULL,
    TeacherID    VARCHAR(10) NOT NULL,
    DepartmentID VARCHAR(10) NOT NULL,
    RoomID       VARCHAR(10) NOT NULL,
    Grade        VARCHAR(5),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID),
    FOREIGN KEY (TeacherID) REFERENCES Teacher(TeacherID),
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID),
    FOREIGN KEY (RoomID) REFERENCES Classroom(RoomID)
);

-- ==========================================
-- INSERT INITIAL SAMPLE DATA
-- ==========================================

INSERT INTO Student (StudentID, StudentName, Email) VALUES
('S001', 'Raj Kumar', 'raj@college.edu'),
('S002', 'Maya Singh', 'maya@college.edu'),
('S003', 'Ali Khan', 'ali@college.edu'),
('S004', 'Priya Joshi', 'priya@college.edu');

INSERT INTO Course (CourseID, CourseName) VALUES
('C01', 'Database'),
('C02', 'Programming');

INSERT INTO Teacher (TeacherID, TeacherName) VALUES
('T01', 'Dr. Sharma'),
('T02', 'Dr. Patel');

INSERT INTO Department (DepartmentID, DepartmentName) VALUES
('D01', 'Computer Science'),
('D02', 'Mathematics');

INSERT INTO Classroom (RoomID, RoomNumber, Capacity) VALUES
('R01', 'A101', 40),
('R02', 'Lab-C', 25);

INSERT INTO Enrollment (EnrollmentID, StudentID, CourseID, TeacherID, DepartmentID, RoomID, Grade) VALUES
('E001', 'S001', 'C01', 'T01', 'D01', 'R01', 'A'),
('E002', 'S001', 'C02', 'T02', 'D01', 'R02', 'A-');

-- ==========================================
-- INSERT OPERATIONS (adding new records)
-- ==========================================

INSERT INTO Student (StudentID, StudentName, Email)
VALUES ('S005', 'Sarah Ahmed', 'sarah@college.edu');

INSERT INTO Course (CourseID, CourseName)
VALUES ('C03', 'Artificial Intelligence');

INSERT INTO Teacher (TeacherID, TeacherName)
VALUES ('T03', 'Dr. Kumar');

INSERT INTO Department (DepartmentID, DepartmentName)
VALUES ('D03', 'Data Science');

-- ==========================================
-- SELECT OPERATIONS
-- ==========================================

SELECT * FROM Student;

SELECT * FROM Course;

SELECT * FROM Teacher;

SELECT StudentName, Email FROM Student;

-- ==========================================
-- JOIN OPERATIONS
-- ==========================================

-- Student names with their enrolled course names
SELECT S.StudentName, C.CourseName
FROM Student S
INNER JOIN Enrollment E ON S.StudentID = E.StudentID
INNER JOIN Course C ON E.CourseID = C.CourseID;

-- Course names with their teacher names
SELECT C.CourseName, T.TeacherName
FROM Course C
INNER JOIN Enrollment E ON C.CourseID = E.CourseID
INNER JOIN Teacher T ON E.TeacherID = T.TeacherID;

-- Student name, course name, and grade for all enrollments
SELECT S.StudentName, C.CourseName, E.Grade
FROM Student S
INNER JOIN Enrollment E ON S.StudentID = E.StudentID
INNER JOIN Course C ON E.CourseID = C.CourseID;