CREATE DATABASE IF NOT EXISTS UniversityManagementSystem;


USE UniversityManagementSystem;

CREATE TABLE Department (
     department_id INT PRIMARY KEY AUTO_INCREMENT,
     department_name VARCHAR(100) NOT NULL UNIQUE,
     faculty VARCHAR(100) NOT NULL,
     building VARCHAR(50),
     department_phone VARCHAR(15),
     INDEX idx_department_name (department_name)
 );

CREATE TABLE Classroom (
     classroom_id INT PRIMARY KEY AUTO_INCREMENT,
     building VARCHAR(50) NOT NULL,
     room_number VARCHAR(10) NOT NULL,
     capacity INT NOT NULL CHECK (capacity > 0),
     has_projector BOOLEAN DEFAULT FALSE,
     has_computer BOOLEAN DEFAULT FALSE,
     UNIQUE KEY unique_classroom (building, room_number)
 );

CREATE TABLE Student (
     student_id INT PRIMARY KEY AUTO_INCREMENT,
     first_name VARCHAR(50) NOT NULL,
     last_name VARCHAR(50) NOT NULL,
     student_full_name VARCHAR(101) GENERATED ALWAYS AS (CONCAT(first_name, ' ', last_name)) VIRTUAL,
     birth_date DATE NOT NULL,
     student_email VARCHAR(100) UNIQUE NOT NULL,
     student_phone VARCHAR(15),
     enrollment_year YEAR NOT NULL,
     department_id INT NOT NULL,
     FOREIGN KEY (department_id) REFERENCES Department(department_id)
         ON UPDATE CASCADE
         ON DELETE RESTRICT,
     INDEX idx_student_name (last_name, first_name),
     CHECK (enrollment_year >= 2000)
 );

CREATE TABLE Instructor (
     instructor_id INT PRIMARY KEY AUTO_INCREMENT,
     first_name VARCHAR(50) NOT NULL,
     last_name VARCHAR(50) NOT NULL,
     instructor_full_name VARCHAR(101) GENERATED ALWAYS AS (CONCAT(first_name, ' ', last_name)) VIRTUAL,
     instructor_title ENUM('Prof.', 'Assoc.Prof.', 'Dr.', 'Lect.') DEFAULT 'Dr.',
     instructor_email VARCHAR(100) UNIQUE NOT NULL,
     office_room VARCHAR(20),
     department_id INT NOT NULL,
     FOREIGN KEY (department_id) REFERENCES Department(department_id)
         ON UPDATE CASCADE
         ON DELETE RESTRICT,
     INDEX idx_instructor_name (last_name, first_name)
 );

CREATE TABLE Course (
     course_code VARCHAR(10) PRIMARY KEY,
     course_name VARCHAR(150) NOT NULL,
     credits INT NOT NULL CHECK (credits BETWEEN 1 AND 8),
     weekly_hours INT NOT NULL CHECK (weekly_hours BETWEEN 1 AND 10),
     description TEXT,
     department_id INT NOT NULL,
     instructor_id INT NOT NULL,
     classroom_id INT,
     FOREIGN KEY (department_id) REFERENCES Department(department_id)
         ON UPDATE CASCADE
         ON DELETE RESTRICT,
     FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
         ON UPDATE CASCADE
         ON DELETE RESTRICT,
     FOREIGN KEY (classroom_id) REFERENCES Classroom(classroom_id)
         ON UPDATE CASCADE
         ON DELETE SET NULL,
     INDEX idx_course_name (course_name)
 );

CREATE TABLE Enrollment (
     enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
     student_id INT NOT NULL,
     course_code VARCHAR(10) NOT NULL,
     enrollment_date DATE DEFAULT (CURDATE()),
     midterm_grade DECIMAL(4,2) CHECK (midterm_grade BETWEEN 0 AND 100 OR midterm_grade IS NULL),
     final_grade DECIMAL(4,2) CHECK (final_grade BETWEEN 0 AND 100 OR final_grade IS NULL),
     letter_grade VARCHAR(2) GENERATED ALWAYS AS (
         CASE
             WHEN final_grade IS NULL THEN NULL
             WHEN final_grade >= 90 THEN 'AA'
             WHEN final_grade >= 85 THEN 'BA'
             WHEN final_grade >= 80 THEN 'BB'
             WHEN final_grade >= 75 THEN 'CB'
             WHEN final_grade >= 70 THEN 'CC'
             WHEN final_grade >= 60 THEN 'DC'
             WHEN final_grade >= 50 THEN 'DD'
             WHEN final_grade >= 40 THEN 'FD'
             ELSE 'FF'
         END
     ) VIRTUAL,
     FOREIGN KEY (student_id) REFERENCES Student(student_id)
         ON UPDATE CASCADE
         ON DELETE CASCADE,
     FOREIGN KEY (course_code) REFERENCES Course(course_code)
         ON UPDATE CASCADE
         ON DELETE CASCADE,
     UNIQUE KEY unique_enrollment (student_id, course_code),
     INDEX idx_enrollment_date (enrollment_date)
 );

ALTER TABLE Student
 ADD CONSTRAINT chk_student_email_format
 CHECK (student_email LIKE '%@st.university.example');

ALTER TABLE Instructor
 ADD CONSTRAINT chk_instructor_email_format
 CHECK (instructor_email LIKE '%@university.example');

INSERT INTO Department (department_name, faculty, building, department_phone) VALUES
 ('Computer Engineering', 'Faculty of Engineering and Natural Sciences', 'A Block', '0000-000-1001'),
 ('Psychology', 'Faculty of Humanities and Social Sciences', 'B Block', '0000-000-1002'),
 ('Software Engineering', 'Faculty of Engineering and Natural Sciences', 'A Block', '0000-000-1003');

INSERT INTO Classroom (building, room_number, capacity, has_projector, has_computer) VALUES
 ('A Block', 'A101', 50, TRUE, TRUE),
 ('A Block', 'A102', 40, TRUE, FALSE),
 ('B Block', 'B201', 100, TRUE, TRUE),
 ('C Block', 'C301', 30, FALSE, FALSE),
 ('A Block', 'A103', 60, TRUE, TRUE);

INSERT INTO Instructor (first_name, last_name, instructor_title, instructor_email, office_room, department_id) VALUES
 ('Emily', 'Carter', 'Dr.', 'emily.carter@university.example', 'A101', 1),
 ('Laura', 'Bennett', 'Dr.', 'laura.bennett@university.example', 'A102', 1),
 ('Thomas', 'Reed', 'Prof.', 'thomas.reed@university.example', 'B201', 2),
 ('Anna', 'Collins', 'Lect.', 'anna.collins@university.example', 'C301', 3),
 ('David', 'Miller', 'Lect.', 'david.miller@university.example', 'A103', 1);

INSERT INTO Student (first_name, last_name, birth_date, student_email, student_phone, enrollment_year, department_id) VALUES
 ('James', 'Wilson', '2002-03-15', 'james.wilson@st.university.example', '0000-000-2233', 2023, 1),
 ('Olivia', 'Taylor', '2001-07-22', 'olivia.taylor@st.university.example', '0000-000-2234', 2022, 1),
 ('Robert', 'Moore', '2000-11-30', 'robert.moore@st.university.example', '0000-000-2235', 2021, 1),
 ('Sophia', 'Jackson', '2003-02-14', 'sophia.jackson@st.university.example', '0000-000-2236', 2023, 1),
 ('William', 'Martin', '2002-05-10', 'william.martin@st.university.example', '0000-000-2237', 2023, 1),
 ('Isabella', 'Lee', '2001-09-05', 'isabella.lee@st.university.example', '0000-000-2238', 2022, 1),
 ('Benjamin', 'White', '2000-12-25', 'benjamin.white@st.university.example', '0000-000-2239', 2021, 1),
 ('Mia', 'Harris', '2003-01-18', 'mia.harris@st.university.example', '0000-000-2240', 2023, 1),
 ('Daniel', 'Clark', '2002-06-30', 'daniel.clark@st.university.example', '0000-000-2241', 2023, 1),
 ('Charlotte', 'Lewis', '2001-04-12', 'charlotte.lewis@st.university.example', '0000-000-2242', 2022, 1),
 ('Joseph', 'Young', '2002-08-08', 'joseph.young@st.university.example', '0000-000-2243', 2023, 1),
 ('Amelia', 'Walker', '2001-10-19', 'amelia.walker@st.university.example', '0000-000-2244', 2022, 1),
 ('Samuel', 'Hall', '2000-03-22', 'samuel.hall@st.university.example', '0000-000-2245', 2021, 1),
 ('Evelyn', 'Allen', '2003-05-05', 'evelyn.allen@st.university.example', '0000-000-2246', 2023, 1),
 ('Henry', 'King', '2002-07-17', 'henry.king@st.university.example', '0000-000-2247', 2023, 1),
 ('Alexander', 'Scott', '2002-09-11', 'alexander.scott@st.university.example', '0000-000-2248', 2023, 2),
 ('Abigail', 'Green', '2001-11-28', 'abigail.green@st.university.example', '0000-000-2249', 2022, 2),
 ('Christopher', 'Baker', '2000-06-14', 'christopher.baker@st.university.example', '0000-000-2250', 2021, 2),
 ('Emily', 'Adams', '2003-04-03', 'emily.adams@st.university.example', '0000-000-2251', 2023, 2),
 ('Matthew', 'Nelson', '2002-02-26', 'matthew.nelson@st.university.example', '0000-000-2252', 2023, 2),
 ('Elizabeth', 'Carter', '2001-08-09', 'elizabeth.carter@st.university.example', '0000-000-2253', 2022, 2),
 ('Andrew', 'Mitchell', '2000-12-17', 'andrew.mitchell@st.university.example', '0000-000-2254', 2021, 2),
 ('Sofia', 'Perez', '2003-01-23', 'sofia.perez@st.university.example', '0000-000-2255', 2023, 2),
 ('Joshua', 'Roberts', '2002-10-07', 'joshua.roberts@st.university.example', '0000-000-2256', 2023, 2),
 ('Avery', 'Turner', '2001-03-30', 'avery.turner@st.university.example', '0000-000-2257', 2022, 2),
 ('Anthony', 'Phillips', '2002-05-19', 'anthony.phillips@st.university.example', '0000-000-2258', 2023, 3),
 ('Grace', 'Campbell', '2001-07-02', 'grace.campbell@st.university.example', '0000-000-2259', 2022, 3),
 ('Ryan', 'Parker', '2000-09-15', 'ryan.parker@st.university.example', '0000-000-2260', 2021, 3),
 ('Chloe', 'Evans', '2003-11-08', 'chloe.evans@st.university.example', '0000-000-2261', 2023, 3),
 ('Nicholas', 'Edwards', '2002-12-21', 'nicholas.edwards@st.university.example', '0000-000-2262', 2023, 3),
 ('Ella', 'Collins', '2001-04-25', 'ella.collins@st.university.example', '0000-000-2263', 2022, 3),
 ('Jonathan', 'Stewart', '2000-02-14', 'jonathan.stewart@st.university.example', '0000-000-2264', 2021, 3),
 ('Lily', 'Sanchez', '2003-06-18', 'lily.sanchez@st.university.example', '0000-000-2265', 2023, 3),
 ('Nathan', 'Morris', '2002-08-03', 'nathan.morris@st.university.example', '0000-000-2266', 2023, 3),
 ('Victoria', 'Rogers', '2001-10-27', 'victoria.rogers@st.university.example', '0000-000-2267', 2022, 3);

INSERT INTO Course (course_code, course_name, credits, weekly_hours, description, department_id, instructor_id, classroom_id) VALUES
 ('CMP101', 'Introduction to Programming', 4, 6, 'Fundamental programming concepts using Python', 1, 1, 1),
 ('CMP201', 'Database Systems', 5, 6, 'Database design principles and SQL programming', 1, 2, 2),
 ('CMP301', 'Data Structures and Algorithms', 4, 5, 'Analysis of algorithms and data structures', 1, 5, 5),
 ('CMP302', 'Computer Networks', 4, 4, 'Network protocols and communication systems', 1, 2, 1),
 ('CMP401', 'Artificial Intelligence', 5, 6, 'Introduction to AI and machine learning', 1, 1, 2),
 ('PSY101', 'General Psychology', 3, 3, 'Basic concepts and theories in psychology', 2, 3, 3),
 ('PSY201', 'Developmental Psychology', 4, 4, 'Human development across lifespan', 2, 3, 3),
 ('SWE101', 'Software Engineering Principles', 4, 4, 'Fundamentals of software development', 3, 4, 4),
 ('SWE201', 'Web Development', 4, 5, 'Full-stack web development technologies', 3, 4, 4);

INSERT INTO Enrollment (student_id, course_code, enrollment_date, midterm_grade, final_grade) VALUES
 (1, 'CMP101', '2024-09-15', 75.00, 85.00),
 (1, 'CMP201', '2024-09-15', 88.00, 92.00),
 (1, 'CMP301', '2024-09-15', 65.00, 78.00),
 (1, 'CMP302', '2024-09-15', 79.00, 83.00),
 (1, 'CMP401', '2024-09-15', 72.00, 80.00),
 (1, 'SWE101', '2024-09-15', 70.00, 75.00),
 (1, 'PSY101', '2024-09-15', 80.00, 85.00),
 (1, 'SWE201', '2024-09-15', 75.00, 80.00),
 (2, 'CMP101', '2024-09-15', 68.00, 75.00),
 (2, 'CMP201', '2024-09-15', 77.00, 88.00),
 (2, 'CMP301', '2024-09-15', 90.00, 95.00),
 (2, 'CMP302', '2024-09-15', 85.00, 88.00),
 (2, 'SWE101', '2024-09-15', 70.00, 72.00),
 (2, 'CMP401', '2024-09-15', 80.00, 85.00),
 (2, 'PSY201', '2024-09-15', 75.00, 80.00),
 (3, 'CMP101', '2024-09-15', 55.00, 62.00),
 (3, 'CMP301', '2024-09-15', 78.00, 85.00),
 (3, 'CMP401', '2024-09-15', 92.00, 96.00),
 (3, 'SWE201', '2024-09-15', 68.00, 74.00),
 (3, 'PSY101', '2024-09-15', 75.00, 79.00),
 (3, 'CMP201', '2024-09-15', 70.00, 75.00),
 (3, 'CMP302', '2024-09-15', 65.00, 70.00),
 (3, 'SWE101', '2024-09-15', 70.00, 75.00),
 (4, 'CMP101', '2024-09-15', 82.00, 90.00),
 (4, 'CMP201', '2024-09-15', 75.00, 82.00),
 (4, 'CMP302', '2024-09-15', 88.00, 91.00),
 (4, 'CMP401', '2024-09-15', 60.00, 68.00),
 (4, 'SWE101', '2024-09-15', 70.00, 75.00),
 (4, 'PSY101', '2024-09-15', 85.00, 88.00),
 (4, 'CMP301', '2024-09-15', 70.00, 75.00),
 (4, 'SWE201', '2024-09-15', 85.00, 88.00),
 (5, 'CMP101', '2024-09-15', 70.00, 78.00),
 (5, 'CMP201', '2024-09-15', 65.00, 70.00),
 (5, 'CMP301', '2024-09-15', 80.00, 85.00),
 (5, 'CMP302', '2024-09-15', 85.00, 89.00),
 (5, 'CMP401', '2024-09-15', 75.00, 83.00),
 (5, 'PSY201', '2024-09-15', 65.00, 70.00),
 (5, 'SWE101', '2024-09-15', 85.00, 88.00),
 (5, 'SWE201', '2024-09-15', 78.00, 83.00),
 (6, 'CMP201', '2024-09-15', 70.00, 75.00),
 (6, 'CMP301', '2024-09-15', 85.00, 88.00),
 (6, 'CMP401', '2024-09-15', 60.00, 70.00),
 (6, 'SWE201', '2024-09-15', 78.00, 82.00),
 (6, 'PSY201', '2024-09-15', 72.00, 77.00),
 (6, 'CMP101', '2024-09-15', 80.00, 85.00),
 (6, 'CMP302', '2024-09-15', 78.00, 83.00),
 (7, 'CMP101', '2024-09-15', 80.00, 85.00),
 (7, 'CMP201', '2024-09-15', 50.00, 55.00),
 (7, 'CMP301', '2024-09-15', 90.00, 95.00),
 (7, 'CMP302', '2024-09-15', 85.00, 89.00),
 (7, 'CMP401', '2024-09-15', 75.00, 83.00),
 (7, 'SWE101', '2024-09-15', 80.00, 84.00),
 (7, 'PSY101', '2024-09-15', 90.00, 95.00),
 (7, 'PSY201', '2024-09-15', 70.00, 75.00),
 (8, 'CMP101', '2024-09-15', 85.00, 88.00),
 (8, 'CMP201', '2024-09-15', 75.00, 80.00),
 (8, 'CMP301', '2024-09-15', 68.00, 75.00),
 (8, 'CMP302', '2024-09-15', 90.00, 92.00),
 (8, 'SWE201', '2024-09-15', 75.00, 78.00),
 (8, 'CMP401', '2024-09-15', 85.00, 89.00),
 (8, 'SWE101', '2024-09-15', 80.00, 85.00),
 (9, 'CMP101', '2024-09-15', 70.00, 75.00),
 (9, 'CMP201', '2024-09-15', 80.00, 85.00),
 (9, 'CMP301', '2024-09-15', 55.00, 60.00),
 (9, 'CMP401', '2024-09-15', 95.00, 98.00),
 (9, 'SWE101', '2024-09-15', 85.00, 88.00),
 (9, 'CMP302', '2024-09-15', 78.00, 82.00),
 (9, 'PSY201', '2024-09-15', 82.00, 87.00),
 (10, 'CMP101', '2024-09-15', 60.00, 65.00),
 (10, 'CMP201', '2024-09-15', 70.00, 78.00),
 (10, 'CMP302', '2024-09-15', 88.00, 91.00),
 (10, 'CMP401', '2024-09-15', 77.00, 82.00),
 (10, 'PSY101', '2024-09-15', 80.00, 85.00),
 (10, 'SWE201', '2024-09-15', 60.00, 65.00),
 (10, 'CMP301', '2024-09-15', 70.00, 75.00),
 (11, 'CMP101', '2024-09-15', 85.00, 88.00),
 (11, 'CMP201', '2024-09-15', 90.00, 95.00),
 (11, 'CMP301', '2024-09-15', 70.00, 75.00),
 (11, 'CMP302', '2024-09-15', 65.00, 70.00),
 (11, 'CMP401', '2024-09-15', 80.00, 85.00),
 (11, 'SWE201', '2024-09-15', 75.00, 80.00),
 (11, 'PSY101', '2024-09-15', 88.00, 92.00),
 (11, 'SWE101', '2024-09-15', 90.00, 95.00),
 (12, 'CMP101', '2024-09-15', 75.00, 80.00),
 (12, 'CMP301', '2024-09-15', 82.00, 87.00),
 (12, 'CMP401', '2024-09-15', 68.00, 75.00),
 (12, 'SWE101', '2024-09-15', 90.00, 95.00),
 (12, 'PSY201', '2024-09-15', 70.00, 78.00),
 (12, 'CMP201', '2024-09-15', 80.00, 85.00),
 (12, 'CMP302', '2024-09-15', 75.00, 80.00),
 (13, 'CMP201', '2024-09-15', 88.00, 92.00),
 (13, 'CMP302', '2024-09-15', 75.00, 80.00),
 (13, 'CMP401', '2024-09-15', 60.00, 68.00),
 (13, 'SWE201', '2024-09-15', 75.00, 80.00),
 (13, 'PSY101', '2024-09-15', 85.00, 90.00),
 (13, 'CMP301', '2024-09-15', 75.00, 80.00),
 (13, 'CMP101', '2024-09-15', 60.00, 65.00),
 (14, 'CMP101', '2024-09-15', 90.00, 95.00),
 (14, 'CMP201', '2024-09-15', 85.00, 88.00),
 (14, 'CMP301', '2024-09-15', 75.00, 80.00),
 (14, 'CMP302', '2024-09-15', 68.00, 72.00),
 (14, 'CMP401', '2024-09-15', 80.00, 85.00),
 (14, 'SWE101', '2024-09-15', 70.00, 75.00),
 (14, 'PSY101', '2024-09-15', 88.00, 91.00),
 (15, 'CMP101', '2024-09-15', 78.00, 82.00),
 (15, 'CMP201', '2024-09-15', 70.00, 75.00),
 (15, 'CMP301', '2024-09-15', 65.00, 70.00),
 (15, 'CMP401', '2024-09-15', 50.00, 55.00),
 (15, 'SWE201', '2024-09-15', 85.00, 89.00),
 (15, 'CMP302', '2024-09-15', 70.00, 75.00),
 (15, 'PSY201', '2024-09-15', 85.00, 88.00),
 (16, 'PSY101', '2024-09-15', 88.00, 91.00),
 (16, 'PSY201', '2024-09-15', 75.00, 80.00),
 (16, 'CMP101', '2024-09-15', 60.00, 65.00),
 (16, 'SWE101', '2024-09-15', 82.00, 87.00),
 (16, 'CMP401', '2024-09-15', 70.00, 75.00),
 (16, 'CMP201', '2024-09-15', 75.00, 80.00),
 (16, 'CMP301', '2024-09-15', 75.00, 80.00),
 (17, 'PSY101', '2024-09-15', 70.00, 75.00),
 (17, 'PSY201', '2024-09-15', 85.00, 88.00),
 (17, 'CMP201', '2024-09-15', 78.00, 83.00),
 (17, 'SWE201', '2024-09-15', 65.00, 70.00),
 (17, 'CMP301', '2024-09-15', 90.00, 95.00),
 (17, 'CMP101', '2024-09-15', 68.00, 75.00),
 (18, 'PSY101', '2024-09-15', 92.00, 95.00),
 (18, 'PSY201', '2024-09-15', 80.00, 85.00),
 (18, 'CMP302', '2024-09-15', 75.00, 80.00),
 (18, 'SWE101', '2024-09-15', 88.00, 92.00),
 (18, 'CMP401', '2024-09-15', 65.00, 70.00),
 (18, 'CMP201', '2024-09-15', 85.00, 88.00),
 (19, 'PSY101', '2024-09-15', 75.00, 80.00),
 (19, 'PSY201', '2024-09-15', 68.00, 75.00),
 (19, 'CMP101', '2024-09-15', 70.00, 75.00),
 (19, 'SWE201', '2024-09-15', 80.00, 85.00),
 (19, 'CMP201', '2024-09-15', 55.00, 60.00),
 (19, 'CMP301', '2024-09-15', 72.00, 78.00),
 (19, 'CMP302', '2024-09-15', 90.00, 95.00),
 (20, 'PSY101', '2024-09-15', 85.00, 89.00),
 (20, 'PSY201', '2024-09-15', 90.00, 95.00),
 (20, 'CMP302', '2024-09-15', 78.00, 83.00),
 (20, 'SWE101', '2024-09-15', 70.00, 75.00),
 (20, 'CMP401', '2024-09-15', 85.00, 90.00),
 (20, 'CMP101', '2024-09-15', 85.00, 88.00),
 (21, 'PSY101', '2024-09-15', 78.00, 82.00),
 (21, 'PSY201', '2024-09-15', 70.00, 75.00),
 (21, 'CMP101', '2024-09-15', 88.00, 92.00),
 (21, 'SWE201', '2024-09-15', 75.00, 80.00),
 (21, 'CMP301', '2024-09-15', 60.00, 65.00),
 (21, 'CMP401', '2024-09-15', 75.00, 80.00),
 (22, 'PSY101', '2024-09-15', 95.00, 98.00),
 (22, 'PSY201', '2024-09-15', 88.00, 92.00),
 (22, 'CMP201', '2024-09-15', 75.00, 80.00),
 (22, 'SWE101', '2024-09-15', 80.00, 85.00),
 (22, 'CMP401', '2024-09-15', 70.00, 75.00),
 (22, 'CMP302', '2024-09-15', 85.00, 88.00),
 (23, 'PSY101', '2024-09-15', 80.00, 85.00),
 (23, 'PSY201', '2024-09-15', 75.00, 80.00),
 (23, 'CMP101', '2024-09-15', 65.00, 70.00),
 (23, 'SWE201', '2024-09-15', 70.00, 75.00),
 (23, 'CMP301', '2024-09-15', 90.00, 95.00),
 (24, 'PSY101', '2024-09-15', 70.00, 75.00),
 (24, 'PSY201', '2024-09-15', 85.00, 88.00),
 (24, 'CMP201', '2024-09-15', 78.00, 82.00),
 (24, 'SWE101', '2024-09-15', 60.00, 65.00),
 (24, 'CMP401', '2024-09-15', 80.00, 85.00),
 (25, 'PSY101', '2024-09-15', 88.00, 91.00),
 (25, 'PSY201', '2024-09-15', 75.00, 80.00),
 (25, 'CMP302', '2024-09-15', 70.00, 75.00),
 (25, 'SWE201', '2024-09-15', 82.00, 87.00),
 (25, 'CMP301', '2024-09-15', 65.00, 70.00),
 (26, 'SWE101', '2024-09-15', 75.00, 80.00),
 (26, 'SWE201', '2024-09-15', 88.00, 92.00),
 (26, 'CMP101', '2024-09-15', 85.00, 88.00),
 (26, 'CMP201', '2024-09-15', 79.00, 83.00),
 (26, 'CMP301', '2024-09-15', 72.00, 78.00),
 (26, 'CMP401', '2024-09-15', 80.00, 85.00),
 (26, 'PSY101', '2024-09-15', 80.00, 85.00),
 (27, 'SWE101', '2024-09-15', 68.00, 75.00),
 (27, 'SWE201', '2024-09-15', 77.00, 82.00),
 (27, 'CMP201', '2024-09-15', 90.00, 95.00),
 (27, 'CMP302', '2024-09-15', 85.00, 88.00),
 (27, 'PSY101', '2024-09-15', 70.00, 75.00),
 (28, 'SWE101', '2024-09-15', 55.00, 62.00),
 (28, 'SWE201', '2024-09-15', 78.00, 85.00),
 (28, 'CMP101', '2024-09-15', 92.00, 96.00),
 (28, 'CMP301', '2024-09-15', 68.00, 74.00),
 (28, 'PSY201', '2024-09-15', 75.00, 79.00),
 (29, 'SWE101', '2024-09-15', 82.00, 90.00),
 (29, 'SWE201', '2024-09-15', 75.00, 82.00),
 (29, 'CMP302', '2024-09-15', 88.00, 91.00),
 (29, 'CMP401', '2024-09-15', 60.00, 68.00),
 (29, 'CMP201', '2024-09-15', 70.00, 75.00),
 (30, 'SWE101', '2024-09-15', 70.00, 78.00),
 (30, 'SWE201', '2024-09-15', 65.00, 70.00),
 (30, 'CMP101', '2024-09-15', 80.00, 85.00),
 (30, 'CMP301', '2024-09-15', 85.00, 89.00),
 (30, 'CMP401', '2024-09-15', 75.00, 83.00),
 (31, 'SWE101', '2024-09-15', 70.00, 75.00),
 (31, 'SWE201', '2024-09-15', 85.00, 88.00),
 (31, 'CMP201', '2024-09-15', 60.00, 70.00),
 (31, 'CMP302', '2024-09-15', 78.00, 82.00),
 (31, 'PSY101', '2024-09-15', 72.00, 77.00),
 (32, 'SWE101', '2024-09-15', 80.00, 85.00),
 (32, 'SWE201', '2024-09-15', 50.00, 55.00),
 (32, 'CMP101', '2024-09-15', 90.00, 95.00),
 (32, 'CMP301', '2024-09-15', 85.00, 89.00),
 (32, 'CMP401', '2024-09-15', 75.00, 83.00),
 (32, 'PSY201', '2024-09-15', 80.00, 84.00),
 (33, 'SWE101', '2024-09-15', 85.00, 88.00),
 (33, 'SWE201', '2024-09-15', 75.00, 80.00),
 (33, 'CMP201', '2024-09-15', 68.00, 75.00),
 (33, 'CMP302', '2024-09-15', 90.00, 92.00),
 (33, 'CMP101', '2024-09-15', 75.00, 78.00),
 (34, 'SWE101', '2024-09-15', 70.00, 75.00),
 (34, 'SWE201', '2024-09-15', 80.00, 85.00),
 (34, 'CMP301', '2024-09-15', 55.00, 60.00),
 (34, 'CMP401', '2024-09-15', 95.00, 98.00),
 (34, 'PSY101', '2024-09-15', 85.00, 88.00),
 (35, 'SWE101', '2024-09-15', 60.00, 65.00),
 (35, 'SWE201', '2024-09-15', 70.00, 78.00),
 (35, 'CMP101', '2024-09-15', 88.00, 91.00),
 (35, 'CMP201', '2024-09-15', 77.00, 82.00),
 (35, 'CMP301', '2024-09-15', 80.00, 85.00);