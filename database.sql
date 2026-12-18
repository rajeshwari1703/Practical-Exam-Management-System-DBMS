
CREATE DATABASE PracticalExamManagement;
USE PracticalExamManagement;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    roll_no INT,
    branch VARCHAR(30),
    year INT
);

CREATE TABLE Faculty (
    faculty_id INT PRIMARY KEY,
    faculty_name VARCHAR(50),
    subject VARCHAR(50)
);

CREATE TABLE Subject (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(50),
    subject_code VARCHAR(20)
);

CREATE TABLE Exam (
    exam_id INT PRIMARY KEY,
    subject_id INT,
    exam_date DATE,
    exam_time TIME,
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);

CREATE TABLE PracticalMarks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    exam_id INT,
    marks INT,
    grade VARCHAR(5),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (exam_id) REFERENCES Exam(exam_id)
);

CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY,
    student_id INT,
    exam_id INT,
    status VARCHAR(20),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (exam_id) REFERENCES Exam(exam_id)
);

INSERT INTO Student VALUES
(1,'Amit',1,'Computer',2),
(2,'Sneha',2,'Computer',2),
(3,'Raj',3,'Computer',2),
(4,'Priya',4,'Computer',2);

INSERT INTO Faculty VALUES
(101,'Smita Patil','DBMS'),
(102,'Neha Sharma','Programming'),
(103,'Rahul Joshi','Computer Network');

INSERT INTO Subject VALUES
(201,'DBMS','DBMS-301'),
(202,'C++','CPP-302'),
(203,'Computer Network','CN-303');

INSERT INTO Exam VALUES
(301,201,'2026-10-10','10:00:00'),
(302,202,'2026-10-12','10:00:00'),
(303,203,'2026-10-15','10:00:00');

INSERT INTO PracticalMarks VALUES
(1,1,301,85,'A'),
(2,2,301,90,'A+'),
(3,3,301,75,'B+'),
(4,4,301,80,'A');

INSERT INTO Attendance VALUES
(1,1,301,'Present'),
(2,2,301,'Present'),
(3,3,301,'Present'),
(4,4,301,'Absent');

SELECT * FROM Student;
SELECT * FROM Faculty;
SELECT * FROM Subject;
SELECT * FROM Exam;
SELECT * FROM PracticalMarks;
SELECT * FROM Attendance;
