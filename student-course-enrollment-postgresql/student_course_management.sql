-- Student Course Enrollment Management
-- Database: PostgreSQL 13+
--
-- Setup:
-- 1. Create a database named student_course_db in pgAdmin (or with createdb).
-- 2. Connect to student_course_db.
-- 3. Run this entire script.

-- Re-runnable setup: remove existing project tables first.
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;

-- 1. Students
CREATE TABLE students (
    student_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    city VARCHAR(60)
);

-- 2. Courses
CREATE TABLE courses (
    course_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    fee NUMERIC(8, 2) NOT NULL CHECK (fee >= 0)
);

-- 3. Enrollments: links students to courses
CREATE TABLE enrollments (
    enrollment_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id INTEGER NOT NULL REFERENCES students(student_id),
    course_id INTEGER NOT NULL REFERENCES courses(course_id),
    enrollment_date DATE NOT NULL,
    CONSTRAINT unique_student_course UNIQUE (student_id, course_id)
);

-- Sample data
INSERT INTO students (full_name, email, city) VALUES
    ('Aarav Sharma', 'aarav@example.com', 'Bhopal'),
    ('Diya Patel', 'diya@example.com', 'Indore'),
    ('Kabir Mehta', 'kabir@example.com', 'Pune'),
    ('Anaya Singh', 'anaya@example.com', 'Bhopal');

INSERT INTO courses (course_name, fee) VALUES
    ('SQL Fundamentals', 2500.00),
    ('Python Basics', 3000.00),
    ('Web Development', 4500.00);

INSERT INTO enrollments (student_id, course_id, enrollment_date) VALUES
    (1, 1, DATE '2026-11-10'),
    (1, 2, DATE '2026-11-12'),
    (2, 1, DATE '2026-11-15'),
    (3, 3, DATE '2026-11-18'),
    (4, 1, DATE '2026-11-20');

-- REPORT 1: View all students
SELECT *
FROM students
ORDER BY student_id;

-- REPORT 2: Show each student's enrolled courses (INNER JOIN)
SELECT
    s.full_name,
    c.course_name,
    e.enrollment_date
FROM enrollments AS e
INNER JOIN students AS s ON s.student_id = e.student_id
INNER JOIN courses AS c ON c.course_id = e.course_id
ORDER BY s.full_name, c.course_name;

-- REPORT 3: Count enrollments for each course (LEFT JOIN + GROUP BY)
SELECT
    c.course_name,
    COUNT(e.enrollment_id) AS total_students
FROM courses AS c
LEFT JOIN enrollments AS e ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_name
ORDER BY total_students DESC, c.course_name;

-- REPORT 4: Find students enrolled in more than one course (HAVING)
SELECT
    s.full_name,
    COUNT(e.course_id) AS courses_enrolled
FROM students AS s
INNER JOIN enrollments AS e ON e.student_id = s.student_id
GROUP BY s.student_id, s.full_name
HAVING COUNT(e.course_id) > 1;

-- REPORT 5: Estimate course revenue from enrollment count and course fee
SELECT
    c.course_name,
    COUNT(e.enrollment_id) AS total_enrollments,
    COUNT(e.enrollment_id) * c.fee AS expected_revenue
FROM courses AS c
LEFT JOIN enrollments AS e ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_name, c.fee
ORDER BY expected_revenue DESC, c.course_name;
