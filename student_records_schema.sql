CREATE DATABASE student_records_db;
USE student_records_db;   
-- Students table: basic student information
CREATE TABLE students (
student_id INT AUTO_INCREMENT PRIMARY KEY,
admission_number VARCHAR(50) NOT NULL UNIQUE,
first_name VARCHAR(100) NOT NULL,
last_name VARCHAR(100) NOT NULL,
date_of_birth DATE NOT NULL,
gender ENUM('Male','Female','Other') DEFAULT 'Other',
email VARCHAR(255) UNIQUE,
phone VARCHAR(20),
address TEXT,
enrollment_date DATE NOT NULL DEFAULT (CURRENT_DATE),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) 
CREATE TABLE courses (
  course_id INT AUTO_INCREMENT PRIMARY KEY,
  course_code VARCHAR(20) NOT NULL UNIQUE,
  course_name VARCHAR(255) NOT NULL,
  description TEXT,
  credits INT NOT NULL
);
CREATE TABLE instructors (
instructor_id INT AUTO_INCREMENT PRIMARY KEY,
employee_number VARCHAR(50) NOT NULL UNIQUE,
first_name VARCHAR(100) NOT NULL,
last_name VARCHAR(100) NOT NULL,
email VARCHAR(255) UNIQUE,
phone VARCHAR(20),
hire_date DATE,
active BOOLEAN NOT NULL DEFAULT TRUE
);
CREATE TABLE enrollments (
enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
student_id INT NOT NULL,
course_id INT NOT NULL,
enrollment_date DATE NOT NULL DEFAULT (CURRENT_DATE),
status ENUM('Enrolled','Completed','Dropped') DEFAULT 'Enrolled',
CONSTRAINT fk_enrollment_student FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE ON UPDATE CASCADE,
CONSTRAINT fk_enrollment_course FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE ON UPDATE CASCADE
);
-- Classes table: courses taught by instructors in a specific semester
CREATE TABLE classes (
  class_id INT AUTO_INCREMENT PRIMARY KEY,
  course_id INT NOT NULL,
  instructor_id INT NOT NULL,
  semester VARCHAR(20) NOT NULL,
  year YEAR NOT NULL,
  CONSTRAINT fk_class_course FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_class_instructor FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id) ON DELETE CASCADE ON UPDATE CASCADE
);
-- Grades table: records grades for students in classes
CREATE TABLE grades (
grade_id INT AUTO_INCREMENT PRIMARY KEY,
enrollment_id INT NOT NULL,
class_id INT NOT NULL,
grade VARCHAR(5),
date_recorded DATE NOT NULL DEFAULT (CURRENT_DATE),
CONSTRAINT fk_grade_enrollment FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id) ON DELETE CASCADE ON UPDATE CASCADE,
CONSTRAINT fk_grade_class FOREIGN KEY (class_id) REFERENCES classes(class_id) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Departments table: academic departments
CREATE TABLE departments (
department_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL UNIQUE,
description TEXT
);
-- Assign courses to departments (one-to-many)
ALTER TABLE courses
ADD COLUMN department_id INT,
ADD CONSTRAINT fk_course_department FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE SET NULL ON UPDATE CASCADE;



-- Sample Data for Testing
INSERT INTO departments (name, description) VALUES
('Computer Science', 'Department of Computer Science'),
('Mathematics', 'Department of Mathematics');


INSERT INTO courses (course_code, course_name, description, credits, department_id) VALUES
('CS101', 'Introduction to Programming', 'Basics of programming using Python', 4, 1),
('MATH201', 'Calculus II', 'Advanced calculus concepts', 3, 2);


INSERT INTO instructors (employee_number, first_name, last_name, email, phone) VALUES
('EMP001', 'Alice', 'Johnson', 'alice.johnson@example.com', '1234567890'),
('EMP002', 'Bob', 'Smith', 'bob.smith@example.com', '0987654321');


INSERT INTO students (admission_number, first_name, last_name, date_of_birth, gender, email, phone, address) VALUES
('ADM001', 'John', 'Doe', '2000-05-15', 'Male', 'john.doe@example.com', '111222333', '123 Main St'),
('ADM002', 'Jane', 'Doe', '2001-08-21', 'Female', 'jane.doe@example.com', '444555666', '456 Oak St');


INSERT INTO enrollments (student_id, course_id) VALUES
(1, 1),
(2, 2);


INSERT INTO classes (course_id, instructor_id, semester, year) VALUES
(1, 1, 'Fall', 2025),
(2, 2, 'Spring', 2025);


INSERT INTO grades (enrollment_id, class_id, grade) VALUES
(1, 1, 'A'),
(2, 2, 'B');
