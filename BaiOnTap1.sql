CREATE DATABASE IF NOT EXISTS EduPro;
USE EduPro;

CREATE TABLE teachers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2) NOT NULL CHECK (salary >= 0)
);

CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    credits INT NOT NULL CHECK (credits > 0),
    tuition_fee DECIMAL(10,2) NOT NULL CHECK (tuition_fee >= 0),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender ENUM('Male', 'Female', 'Other') NOT NULL
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    date DATE NOT NULL,
    score DECIMAL(4,2),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id),
    CHECK (score BETWEEN 0 AND 10 OR score IS NULL)
);

INSERT INTO teachers (full_name, salary) VALUES
('Nguyen Van A - IT', 1000),
('Tran Thi B - Marketing', 1200),
('Le Van C - IT', 1100);

INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) VALUES
('Database IT', 1, 3, 500),
('Web Development IT', 1, 4, 600),
('Networking IT', 3, 3, 550),
('Digital Marketing', 2, 3, 400),
('Business Analysis', 2, 2, 450),
('Unassigned Course', NULL, 2, 300);

INSERT INTO students (full_name, date_of_birth, gender) VALUES
('Student 1', '2000-01-01', 'Male'),
('Student 2', '2001-02-02', 'Female'),
('Student 3', '2000-03-03', 'Male'),
('Student 4', '2001-04-04', 'Female'),
('Student 5', '2000-05-05', 'Male'),
('Student 6', '2001-06-06', 'Female'),
('Student 7', '2000-07-07', 'Male'),
('Student 8', '2001-08-08', 'Female'),
('Student 9', '2000-09-09', 'Male'),
('Student 10', '2001-10-10', 'Female');

INSERT INTO enrollments (student_id, course_id, date, score) VALUES
(1,1,'2024-01-01',8),
(2,1,'2024-01-01',7),
(3,2,'2024-01-02',9),
(4,2,'2024-01-02',NULL),
(5,3,'2024-01-03',6),
(6,3,'2024-01-03',7),
(7,4,'2024-01-04',8),
(8,4,'2024-01-04',NULL),
(9,5,'2024-01-05',5),
(10,5,'2024-01-05',6),
(1,2,'2024-01-06',7),
(2,3,'2024-01-06',8),
(3,4,'2024-01-07',9),
(4,5,'2024-01-07',6),
(5,6,'2024-01-08',7);

UPDATE teachers
SET salary = salary * 1.10
WHERE full_name LIKE '%IT%';