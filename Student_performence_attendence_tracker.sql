-- CREATE DATABASE student_performance
CREATE DATABASE student_performance;
 -- USE student_performance
 USE student_performance;
CREATE TABLE Departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE);

CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    dob DATE,
    gender VARCHAR(10),
    email VARCHAR(150) UNIQUE,
    phone_number VARCHAR(15),
    address VARCHAR(255),
    admission_date DATE NOT NULL,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id));

CREATE TABLE Faculty (
    faculty_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE,
    phone_number VARCHAR(15),
    department_id INT,
    joining_date DATE,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id));

CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    faculty_id INT,
    FOREIGN KEY (faculty_id) REFERENCES Faculty(faculty_id));

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id),
    UNIQUE (student_id, course_id));

CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    status ENUM('Present', 'Absent', 'Late') NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id),
    UNIQUE (student_id, course_id, attendance_date));

CREATE TABLE Grades (
    grade_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    marks_obtained DECIMAL(5,2) NOT NULL,
    grade VARCHAR(5),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id),
    UNIQUE (student_id, course_id),
    CHECK (marks_obtained BETWEEN 0 AND 100));
    
-- Insert values in Departments TABLE
INSERT INTO Departments (department_name) VALUES
('Computer Science'),
('Information Technology'),
('Mechanical Engineering'),
('Civil Engineering'),
('Electrical Engineering'),
('Electronics Engineering'),
('Business Administration'),
('Mathematics'),
('Physics'),
('Commerce');
-- display all records
Select * FROM Departments ORDER BY(department_id);

-- Insert values in Students TABLE
INSERT INTO Students(name, dob, gender, email, phone_number, address, admission_date, department_id)
VALUES
('Aarav Patel', '2005-01-15', 'Male', 'aarav@example.com', '9000000001', 'Surat', '2023-07-01', 1),
('Diya Shah', '2005-03-22', 'Female', 'diya@example.com', '9000000002', 'Ahmedabad', '2023-07-01', 1),
('Rohan Desai', '2004-11-10', 'Male', 'rohan@example.com', '9000000003', 'Vadodara', '2023-07-02', 2),
('Ananya Mehta', '2005-06-18', 'Female', 'ananya@example.com', '9000000004', 'Surat', '2023-07-02', 2),
('Dhruv Joshi', '2004-09-05', 'Male', 'dhruv@example.com', '9000000005', 'Rajkot', '2023-07-03', 3),
('Kavya Trivedi', '2005-02-14', 'Female', 'kavya@example.com', '9000000006', 'Surat', '2023-07-03', 4),
('Meet Parmar', '2004-12-25', 'Male', 'meet@example.com', '9000000007', 'Bharuch', '2023-07-04', 5),
('Neha Rathod', '2005-04-09', 'Female', 'neha@example.com', '9000000008', 'Surat', '2023-07-04', 6),
('Vivaan Modi', '2004-08-12', 'Male', 'vivaan@example.com', '9000000009', 'Navsari', '2023-07-05', 7),
('Ishita Dave', '2005-07-30', 'Female', 'ishita@example.com', '9000000010', 'Surat', '2023-07-05', 8),
('Yash Solanki', '2004-05-20', 'Male', 'yash@example.com', '9000000011', 'Ahmedabad', '2023-07-06', 9),
('Pooja Vyas', '2005-10-11', 'Female', 'pooja@example.com', '9000000012', 'Surat', '2023-07-06', 10),
('Harsh Patel', '2004-03-17', 'Male', 'harsh@example.com', '9000000013', 'Surat', '2023-07-07', 1),
('Riya Shah', '2005-09-23', 'Female', 'riya@example.com', '9000000014', 'Valsad', '2023-07-07', 2),
('Krish Shah', '2004-06-08', 'Male', 'krish@example.com', '9000000015', 'Surat', '2023-07-08', 1);
-- Add a student without enrollment and grades
INSERT INTO Students(name, admission_date, department_id)
VALUES ('Amit Shah', '2024-07-01', 1);
-- display all records
SELECT * FROM Students;

-- Insert values in Faculty TABLE
INSERT INTO Faculty
(name, email, phone_number, department_id, joining_date)
VALUES
('Dr. Amit Patel', 'amit.faculty@example.com', '9100000001', 1, '2015-06-01'),
('Dr. Priya Shah', 'priya.faculty@example.com', '9100000002', 2, '2016-06-01'),
('Prof. Kiran Desai', 'kiran.faculty@example.com', '9100000003', 3, '2017-07-01'),
('Prof. Rakesh Mehta', 'rakesh.faculty@example.com', '9100000004', 4, '2018-07-01'),
('Dr. Sneha Joshi', 'sneha.faculty@example.com', '9100000005', 5, '2019-06-01'),
('Prof. Vijay Trivedi', 'vijay.faculty@example.com', '9100000006', 6, '2020-06-01'),
('Dr. Anjali Parmar', 'anjali.faculty@example.com', '9100000007', 7, '2015-07-01'),
('Prof. Sanjay Rathod', 'sanjay.faculty@example.com', '9100000008', 8, '2014-06-01'),
('Dr. Meera Modi', 'meera.faculty@example.com', '9100000009', 9, '2018-06-01'),
('Prof. Raj Dave', 'raj.faculty@example.com', '9100000010', 10, '2017-06-01');
-- display all records
SELECT * FROM Faculty;

-- Insert values in Courses TABLE
INSERT INTO Courses (course_name, faculty_id) VALUES
('Database Management System', 1),
('Data Structures', 1),
('Computer Programming', 1),
('Web Development', 2),
('Operating Systems', 2),
('Thermodynamics', 3),
('Structural Engineering', 4),
('Electrical Machines', 5),
('Digital Electronics', 6),
('Business Management', 7),
('Linear Algebra', 8),
('Engineering Mathematics', 8),
('Applied Physics', 9),
('Financial Accounting', 10),
('Computer Networks', 2);
-- Add a course without an assigned faculty member
INSERT INTO Courses (course_name, faculty_id)
VALUES ('Artificial Intelligence', NULL);
-- display all records
SELECT * FROM Courses;

-- Insert values in Enrollments TABLE
INSERT INTO Enrollments(student_id, course_id, enrollment_date)
VALUES
(1, 1, '2023-07-10'),
(2, 1, '2023-07-10'),
(3, 4, '2023-07-10'),
(4, 5, '2023-07-10'),
(5, 6, '2023-07-11'),
(6, 7, '2023-07-11'),
(7, 8, '2023-07-11'),
(8, 9, '2023-07-12'),
(9, 10, '2023-07-12'),
(10, 11, '2023-07-12'),
(11, 13, '2023-07-13'),
(12, 14, '2023-07-13'),
(13, 2, '2023-07-13'),
(14, 15, '2023-07-14'),
(15, 3, '2023-07-14');
-- display all records
SELECT * FROM Enrollments;

-- Insert values in Attendance TABLE
INSERT INTO Attendance(student_id, course_id, attendance_date, status)
VALUES
(1, 1, '2023-08-01', 'Present'),
(2, 1, '2023-08-01', 'Present'),
(3, 4, '2023-08-01', 'Absent'),
(4, 5, '2023-08-01', 'Late'),
(5, 6, '2023-08-01', 'Present'),
(6, 7, '2023-08-01', 'Present'),
(7, 8, '2023-08-01', 'Absent'),
(8, 9, '2023-08-01', 'Present'),
(9, 10, '2023-08-01', 'Present'),
(10, 11, '2023-08-01', 'Late'),
(11, 13, '2023-08-01', 'Present'),
(12, 14, '2023-08-01', 'Present'),
(13, 2, '2023-08-01', 'Present'),
(14, 15, '2023-08-01', 'Absent'),
(15, 3, '2023-08-01', 'Present');
-- display all records
SELECT * FROM Attendance;

-- Insert values in Grades TABLE
INSERT INTO Grades
(student_id, course_id, marks_obtained, grade)
VALUES
(1, 1, 92.50, 'A+'),
(2, 1, 88.00, 'A'),
(3, 4, 75.00, 'B+'),
(4, 5, 95.00, 'A+'),
(5, 6, 67.50, 'B'),
(6, 7, 82.00, 'A'),
(7, 8, 55.00, 'C'),
(8, 9, 90.00, 'A+'),
(9, 10, 78.50, 'B+'),
(10, 11, 85.00, 'A'),
(11, 13, 62.00, 'B'),
(12, 14, 72.00, 'B+'),
(13, 2, 45.00, 'D'),
(14, 15, 38.00, 'F'),
(15, 3, 96.00, 'A+');
-- display all records
SELECT * FROM Grades;

SELECT 'Departments' AS table_name, COUNT(*) AS total FROM Departments
UNION ALL
SELECT 'Students', COUNT(*) FROM Students
UNION ALL
SELECT 'Faculty', COUNT(*) FROM Faculty
UNION ALL
SELECT 'Courses', COUNT(*) FROM Courses
UNION ALL
SELECT 'Enrollments', COUNT(*) FROM Enrollments
UNION ALL
SELECT 'Attendance', COUNT(*) FROM Attendance
UNION ALL
SELECT 'Grades', COUNT(*) FROM Grades;

-- Implement CRUD Operations:
-- Insert new records
-- Insert a new student
INSERT INTO Students(name, dob, gender, email, phone_number, address, admission_date, department_id)
VALUES
('Aditya Patel', '2005-08-15', 'Male','aditya@example.com', '9000000016', 'Surat', '2023-07-15', 1);

-- Insert a new faculty member
INSERT INTO Faculty(name, email, phone_number, department_id, joining_date)
VALUES
('Prof. Rahul Shah', 'rahul.faculty@example.com','9100000011', 1, '2023-07-01');

-- Insert a new course
INSERT INTO Courses (course_name, faculty_id)
VALUES ('Advanced SQL', 11);
-- Enroll the new student in the new course
INSERT INTO Enrollments(student_id, course_id, enrollment_date)
VALUES (16, 16, '2023-07-16');

-- Display existing records
-- Display all students
SELECT * FROM Students;
-- Display all faculty members
SELECT * FROM Faculty;
-- Display all courses
SELECT * FROM Courses;
-- Display all enrollments
SELECT * FROM Enrollments;

-- Update email, phone number and address of the student with student_id 1
 UPDATE Students SET email = 'aarav.new@example.com', phone_number = '9000000099', address = 'Surat, Gujarat' WHERE student_id = 1;
-- Verify the updated student record
SELECT * FROM Students WHERE student_id = 1;

-- Remove a dropped-out student
-- Delete the student's attendance records
DELETE FROM Attendance WHERE student_id = 16;
-- Delete the student's grade records
DELETE FROM Grades WHERE student_id = 16;
-- Delete the student's enrollment records
DELETE FROM Enrollments WHERE student_id = 16;
-- Delete the student
DELETE FROM Students WHERE student_id = 16;
-- Verify deletion
SELECT * FROM Students WHERE student_id = 16;

-- WHERE: Get students in Computer Science
SELECT s.student_id, s.name, d.department_name FROM Students s
JOIN Departments d ON s.department_id = d.department_id WHERE d.department_name = 'Computer Science';

-- LIMIT: Get the top 10 students by average marks
SELECT s.student_id, s.name, AVG(g.marks_obtained) AS average_marks FROM Students s
JOIN Grades g ON s.student_id = g.student_id GROUP BY s.student_id, s.name
ORDER BY average_marks DESC LIMIT 10;

-- 3. HAVING: Get students with attendance below 75%
-- Count Present and Late as attended
SELECT s.student_id, s.name, SUM(a.status IN ('Present', 'Late')) * 100.0 / COUNT(*) AS attendance_percentage
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id GROUP BY s.student_id, s.name HAVING attendance_percentage < 75;

-- AND: Attendance below 50% and average marks below 40
SELECT s.name,AVG(g.marks_obtained) AS average_marks,AVG(a.status IN ('Present', 'Late')) * 100 AS attendance_percentage
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id, s.name
HAVING attendance_percentage < 50 AND average_marks < 40;

-- OR: Average marks above 90 or perfect attendance
SELECT s.name FROM Students s
LEFT JOIN Grades g ON s.student_id = g.student_id
LEFT JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id, s.name
HAVING AVG(g.marks_obtained) > 90 OR AVG(a.status IN ('Present', 'Late')) = 1;

-- 3. NOT: Faculty members not assigned to any course
SELECT faculty_id, name FROM Faculty f WHERE NOT EXISTS (SELECT 1 FROM Courses c
    WHERE c.faculty_id = f.faculty_id);

-- List students alphabetically by name
SELECT student_id, name FROM Students ORDER BY name ASC;

-- Count students in each department
SELECT d.department_name, COUNT(s.student_id) AS total_students FROM Departments d
LEFT JOIN Students s ON d.department_id = s.department_id GROUP BY d.department_id, d.department_name;

-- 3. Show average marks per course
SELECT c.course_name, AVG(g.marks_obtained) AS average_marks FROM Courses c
JOIN Grades g ON c.course_id = g.course_id
GROUP BY c.course_id, c.course_name;

-- Find each student's attendance percentage
SELECT s.student_id, s.name,
       SUM(a.status IN ('Present', 'Late')) * 100.0 / COUNT(*)
           AS attendance_percentage
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id, s.name;

-- Find the average attendance percentage across students
SELECT AVG(attendance_percentage) AS average_attendance
FROM (SELECT student_id, SUM(status IN ('Present', 'Late')) * 100.0 / COUNT(*)AS attendance_percentage
    FROM Attendance GROUP BY student_id) AS student_attendance;

-- Find the highest and lowest marks in each course
SELECT c.course_name, MAX(g.marks_obtained) AS highest_marks,MIN(g.marks_obtained) AS lowest_marks
FROM Courses c
JOIN Grades g ON c.course_id = g.course_id GROUP BY c.course_id, c.course_name;

-- Count the total number of students per department
SELECT d.department_name, COUNT(s.student_id) AS total_students
FROM Departments d
LEFT JOIN Students s ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;

-- INNER JOIN: Students and their departments
SELECT s.*, d.department_name  FROM Students s 
INNER JOIN Departments d ON s.department_id = d.department_id ORDER BY(student_id);

-- LEFT JOIN: Students not enrolled in any course
SELECT s.student_id, s.name FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id WHERE e.enrollment_id IS NULL;

-- 3. RIGHT JOIN: Courses with no faculty assigned
SELECT c.course_id, c.course_name
FROM Faculty f 
RIGHT JOIN Courses c ON f.faculty_id = c.faculty_id WHERE f.faculty_id IS NULL;

-- 4. FULL OUTER JOIN: Students without grades
SELECT s.student_id, s.name
FROM Students s
LEFT JOIN Grades g ON s.student_id = g.student_id WHERE g.grade_id IS NULL
UNION
SELECT s.student_id, s.name
FROM Students s
RIGHT JOIN Grades g ON s.student_id = g.student_id WHERE s.student_id IS NULL;

-- Students with marks above the overall average
SELECT s.name, g.course_id, g.marks_obtained
FROM Students s
JOIN Grades g ON s.student_id = g.student_id WHERE g.marks_obtained > (
    SELECT AVG(marks_obtained)FROM Grades);

-- Courses taught by faculty with at least 5 years of experience
SELECT course_name
FROM Courses
WHERE faculty_id IN (SELECT faculty_id FROM Faculty
    WHERE joining_date <= DATE_SUB(CURDATE(), INTERVAL 5 YEAR));

-- Students who missed more than 10 classes
SELECT student_id, name
FROM Students
WHERE student_id IN (SELECT student_id FROM Attendance
    WHERE status = 'Absent' GROUP BY student_id HAVING COUNT(*) > 10);

-- Extract the month from attendance dates
SELECT attendance_date, MONTH(attendance_date) AS month_number FROM Attendance;

-- Calculate years since each student's admission
SELECT name, admission_date, TIMESTAMPDIFF(YEAR, admission_date, CURDATE()) AS years_since_admission
FROM Students;

-- 3. Format attendance date as DD-MM-YYYY
SELECT attendance_date, DATE_FORMAT(attendance_date, '%d-%m-%Y') AS formatted_date
FROM Attendance;

-- Convert faculty names to uppercase
SELECT UPPER(name) FROM Faculty;

-- Remove extra spaces from student names
SELECT TRIM(name) FROM Students;

-- Replace NULL emails with 'Email Not Provided'
SELECT IFNULL(email, 'Email Not Provided') FROM Students;

-- Rank students based on overall marks
SELECT student_id, SUM(marks_obtained) AS total_marks,
       RANK() OVER (ORDER BY SUM(marks_obtained) DESC) AS student_rank
FROM Grades GROUP BY student_id;

-- Show cumulative attendance percentage per course
SELECT course_id, attendance_date, ROUND(100.0 * SUM(SUM(status = 'Present')) OVER (
           PARTITION BY course_id ORDER BY attendance_date) / SUM(COUNT(*)) OVER (
           PARTITION BY course_id ORDER BY attendance_date), 2) AS attendance_percentage
FROM Attendance GROUP BY course_id, attendance_date;

-- Display running total of enrollments per month
SELECT DATE_FORMAT(enrollment_date, '%Y-%m') AS month,SUM(COUNT(*)) OVER (
           ORDER BY DATE_FORMAT(enrollment_date, '%Y-%m')) AS running_total
FROM Enrollments GROUP BY DATE_FORMAT(enrollment_date, '%Y-%m');

-- Assign performance levels based on marks
SELECT student_id, course_id, marks_obtained,
       CASE
           WHEN marks_obtained > 90 THEN 'Excellent'
           WHEN marks_obtained BETWEEN 75 AND 90 THEN 'Good'
           ELSE 'Needs Improvement'
       END AS performance_level
FROM Grades;

-- Categorize attendance per student across all courses
SELECT student_id,
       ROUND(100.0 * SUM(status = 'Present') / COUNT(*), 2)
           AS attendance_percentage,
       CASE
           WHEN 100.0 * SUM(status = 'Present') / COUNT(*) > 80
               THEN 'Regular'
           WHEN 100.0 * SUM(status = 'Present') / COUNT(*)
                BETWEEN 50 AND 80 THEN 'Irregular'
           ELSE 'Defaulter'
       END AS attendance_category
FROM Attendance GROUP BY student_id;

