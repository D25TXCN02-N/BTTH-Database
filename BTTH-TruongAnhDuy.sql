CREATE DATABASE bai_tap_thu_hoach;
USE bai_tap_thu_hoach;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    age INT
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    tuition_fee DECIMAL(10,2)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    score DECIMAL(4,2),

    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO students(full_name, gender, age) VALUES
('Nguyen Van A','Nam',20),
('Tran Thi B','Nu',21),
('Le Van C','Nam',22),
('Pham Thi D','Nu',19),
('Hoang Van E','Nam',23),
('Do Thi F','Nu',20),
('Nguyen Van G','Nam',21),
('Tran Thi H','Nu',22),
('Le Van I','Nam',20),
('Pham Thi K','Nu',19);

INSERT INTO courses(course_name, tuition_fee) VALUES
('Java',3000000),
('Python',3500000),
('MySQL',2500000),
('ReactJS',4000000),
('Testing',2000000);

INSERT INTO enrollments(student_id, course_id, enroll_date, score) VALUES
(1,1,'2025-01-10',8.5),
(1,2,'2025-01-12',9.0),
(2,1,'2025-01-15',7.5),
(2,3,'2025-01-20',8.0),
(3,2,'2025-01-18',9.5),
(3,4,'2025-01-22',8.8),
(4,5,'2025-01-25',6.5),
(5,1,'2025-02-01',7.8),
(6,2,'2025-02-03',8.2),
(7,3,'2025-02-05',7.0),
(8,4,'2025-02-07',9.1),
(9,5,'2025-02-09',6.8),
(10,1,'2025-02-10',8.7),
(5,2,'2025-02-12',9.2),
(6,4,'2025-02-15',8.9);

-- Câu 1
SELECT * FROM students;

-- Câu 2
SELECT full_name AS 'Tên sinh viên', age AS 'Tuổi'
FROM students;

-- Câu 3
UPDATE students
SET age = 25
WHERE student_id = 1;

-- Câu 4
DELETE FROM enrollments
WHERE enrollment_id = 15;

-- Câu 5
SELECT COUNT(*) AS total_students
FROM students;

-- Câu 6
SELECT
    MAX(score) AS highest_score,
    MIN(score) AS lowest_score,
    AVG(score) AS average_score
FROM enrollments;

-- Câu 7
SELECT SUM(tuition_fee) AS total_fee
FROM courses;

-- Câu 8
SELECT c.course_name, COUNT(e.student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name;

-- Câu 9
SELECT c.course_name, AVG(e.score) AS average_score
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name;

-- Câu 10
SELECT c.course_name, COUNT(e.student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name
HAVING COUNT(e.student_id) > 2;

-- Câu 11
SELECT s.full_name, e.score
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
WHERE e.score = (
    SELECT MAX(score)
    FROM enrollments
);

-- Câu 12
SELECT s.full_name, e.score
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
WHERE e.score = (
    SELECT MIN(score)
    FROM enrollments
);

-- Câu 13
SELECT s.full_name, e.score
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
WHERE e.score > (
    SELECT AVG(score)
    FROM enrollments
);

-- Câu 14
SELECT *
FROM courses
WHERE tuition_fee = (
    SELECT MAX(tuition_fee)
    FROM courses
);

-- Câu 15
SELECT
    s.full_name,
    c.course_name,
    e.score
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
JOIN courses c
ON e.course_id = c.course_id;

-- Câu 16
SELECT
    s.full_name,
    c.course_name,
    e.enroll_date
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
JOIN courses c
ON e.course_id = c.course_id;

-- Câu 17
SELECT c.course_name, COUNT(e.student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name;

-- Câu 18
SELECT c.course_name, AVG(e.score) AS average_score
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name;

-- Câu 19
SELECT c.course_name, COUNT(e.student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name
ORDER BY total_student DESC
LIMIT 1;

-- Câu 20
SELECT s.full_name, COUNT(e.course_id) AS total_courses
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
GROUP BY s.student_id, s.full_name
ORDER BY total_courses DESC
LIMIT 1;

-- Câu 21
SELECT
    s.full_name,
    c.course_name,
    e.score
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
JOIN courses c
ON e.course_id = c.course_id
WHERE e.score > (
    SELECT AVG(score)
    FROM enrollments
    WHERE course_id = e.course_id
);
