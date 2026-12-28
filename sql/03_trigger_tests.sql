USE UniversityManagementSystem;

SELECT
     c.course_code,
     c.course_name,
     cl.building,
     cl.room_number,
     cl.capacity,
     COUNT(e.student_id) AS current_enrollment
 FROM Course c
 JOIN Classroom cl ON c.classroom_id = cl.classroom_id
 LEFT JOIN Enrollment e ON c.course_code = e.course_code
 WHERE c.course_code = 'CMP101'
 GROUP BY c.course_code;

SELECT COUNT(*) AS current_enrollment FROM Enrollment WHERE course_code = 'CMP101';

UPDATE Classroom SET capacity = 15 WHERE classroom_id = 1;

INSERT INTO Enrollment (student_id, course_code) VALUES (16, 'CMP101');

UPDATE Classroom SET capacity = 50 WHERE classroom_id = 1;

SELECT student_id, first_name, last_name, student_email, student_full_name FROM Student WHERE student_id = 1;

UPDATE Student SET first_name = 'Michael', last_name = 'Johnson' WHERE student_id = 1;

SELECT student_id, first_name, last_name, student_email, student_full_name FROM Student WHERE student_id = 1;

UPDATE Student SET first_name = 'Ömer', last_name = 'Çelik' WHERE student_id = 2;

SELECT student_id, first_name, last_name, student_email, student_full_name FROM Student WHERE student_id = 2;

UPDATE Student SET last_name = 'Smith' WHERE student_id = 3;

SELECT student_id, first_name, last_name, student_email, student_full_name FROM Student WHERE student_id = 3;

UPDATE Student SET student_phone = '0000-000-8888' WHERE student_id = 4;

SELECT student_id, first_name, last_name, student_email, student_phone FROM Student WHERE student_id = 4;