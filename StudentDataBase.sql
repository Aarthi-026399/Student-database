-- Create a new database
CREATE DATABASE course_registration_db;

-- Use the created database
USE course_registration_db;

-- Table 1: Students
CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL
);

-- Table 2: Courses
CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    instructor VARCHAR(100) NOT NULL
);

-- Table 3: Registrations
CREATE TABLE registrations (
    reg_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    UNIQUE (student_id, course_id)
);

-- Optional: Insert some sample courses
INSERT INTO courses (course_name, instructor) VALUES
('Java Programming', 'Dr. Ramesh Kumar'),
('Database Management Systems', 'Prof. Anjali Singh'),
('Data Structures', 'Dr. Arun Krishnan'),
('Computer Networks', 'Prof. Priya Das'),
('Operating Systems', 'Dr. Sanjay Mehta');

-- Verify tables
SHOW TABLES;

-- Optional: Check sample data
SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM registrations;