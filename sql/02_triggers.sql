USE UniversityManagementSystem;

DELIMITER $$
CREATE TRIGGER check_classroom_capacity
 BEFORE INSERT ON Enrollment
 FOR EACH ROW
 BEGIN
     DECLARE current_enrollment INT;
     DECLARE classroom_capacity INT;
     DECLARE course_classroom_id INT;

     SELECT classroom_id INTO course_classroom_id
     FROM Course
     WHERE course_code = NEW.course_code;

     IF course_classroom_id IS NOT NULL THEN
         SELECT capacity INTO classroom_capacity
         FROM Classroom
         WHERE classroom_id = course_classroom_id;

         SELECT COUNT(*) INTO current_enrollment
         FROM Enrollment
         WHERE course_code = NEW.course_code;

         IF current_enrollment >= classroom_capacity THEN
             SIGNAL SQLSTATE '45000'
             SET MESSAGE_TEXT = 'Classroom capacity is full! Cannot enroll more students.';
         END IF;
     END IF;
 END $$

DELIMITER $$
CREATE TRIGGER update_student_email
 BEFORE UPDATE ON Student
 FOR EACH ROW
 BEGIN
     IF NEW.first_name != OLD.first_name OR NEW.last_name != OLD.last_name THEN
         SET NEW.student_email = LOWER(
             CONCAT(
                 REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(
                     CONCAT(NEW.first_name, '.', NEW.last_name),
                     'ç', 'c'), 'ğ', 'g'), 'ı', 'i'), 'ö', 'o'), 'ş', 's'), 'ü', 'u'), 'Ç', 'c'), 'Ğ', 'g')
                 , '@st.university.example'
             )
         );
     END IF;
 END $$

DELIMITER ;
