-- Backend Development, Day 6: Student Management System

-- STEP 1: Create the database
CREATE DATABASE student_management_system;
SHOW DATABASES;
USE student_management_system;

-- STEP 2: Parent tables (create these before students)
-- Bonus: teachers table
CREATE TABLE teachers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    teacher_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL UNIQUE,
    course_duration VARCHAR(50) NOT NULL,
    course_fee DECIMAL(10,2) NOT NULL DEFAULT 5000.00,
    description TEXT,
    teacher_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_courses_teacher
        FOREIGN KEY (teacher_id) REFERENCES teachers(id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- STEP 3: Students table with foreign key (one course, many students)
CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
    age INT NOT NULL,
    gender ENUM('Male','Female','Other') NOT NULL,
    address VARCHAR(255),
    course_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_students_course
        FOREIGN KEY (course_id) REFERENCES courses(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- STEP 4: Check the structure and relationship
DESCRIBE students;
DESCRIBE courses;
SHOW CREATE TABLE students;

-- STEP 5: Insert records (teachers, then courses, then students)
INSERT INTO teachers (teacher_name, email) VALUES
('Ravi Kumar', 'ravi@example.com'),
('Priya Sharma', 'priya@example.com'),
('Arun Raj', 'arun@example.com');

INSERT INTO courses (course_name, course_duration, course_fee, description, teacher_id) VALUES
('PHP Development', '3 Months', 8000, 'PHP and MySQL basics', 1),
('Python Development', '4 Months', 10000, 'Core Python and APIs', 2),
('Full Stack Development', '6 Months', 20000, 'Frontend and backend', 1),
('Data Science', '6 Months', 25000, 'Data analysis and ML', 2),
('UI/UX Design', '2 Months', 7000, 'Design principles and prototyping', 3);

SELECT * FROM courses;

INSERT INTO students (student_name, email, phone, age, gender, address, course_id) VALUES
('Karthik', 'karthik@example.com', '9000000001', 21, 'Male', 'Salem', 1),
('Divya', 'divya@example.com', '9000000002', 22, 'Female', 'Chennai', 2),
('Suresh', 'suresh@example.com', '9000000003', 20, 'Male', 'Thanjavur', 3),
('Meena', 'meena@example.com', '9000000004', 23, 'Female', 'Madurai', 4),
('Anitha', 'anitha@example.com', '9000000005', 21, 'Female', 'Trichy', 5),
('Vignesh', 'vignesh@example.com', '9000000006', 24, 'Male', 'Coimbatore', 3);

-- STEP 6: Retrieve data
-- All students
SELECT * FROM students;

-- JOIN: students with their course names
SELECT s.id, s.student_name, s.email, c.course_name, c.course_fee
FROM students s
INNER JOIN courses c ON s.course_id = c.id
ORDER BY s.id;

-- WHERE condition
SELECT s.student_name, s.age, c.course_name
FROM students s
INNER JOIN courses c ON s.course_id = c.id
WHERE c.course_name = 'Full Stack Development';

-- Bonus: join all three tables
SELECT s.student_name, c.course_name, t.teacher_name
FROM students s
INNER JOIN courses c ON s.course_id = c.id
LEFT JOIN teachers t ON c.teacher_id = t.id;

-- Foreign key test: run this line ALONE (remove the --). It must FAIL.
-- INSERT INTO students (student_name,email,phone,age,gender,course_id) VALUES ('Test','test@example.com','9000000009',20,'Male',99);

/* SELF-REFLECTION ANSWERS

Conceptual
1. Normalization: organising data into related tables so the same fact is not
   stored repeatedly, which avoids update, insert and delete problems.
2. Foreign keys stop a row from pointing to a record that does not exist.
3. One-to-Many: one row in a table relates to many rows in another.
   One course has many students; each student here has one course.
4. Constraints make the database reject invalid or duplicate data.

Code understanding
1. AUTO_INCREMENT gives each new row the next number automatically.
   Numbers from deleted or failed inserts are normally not reused.
2. JOIN matches rows using a condition, here students.course_id = courses.id,
   and returns columns from both as one result.

Critical thinking
1. You get orphan records, missing course names in results and wrong reports.
2. Good design keeps data accurate, makes queries simpler and makes the
   application easier to extend.
*/
