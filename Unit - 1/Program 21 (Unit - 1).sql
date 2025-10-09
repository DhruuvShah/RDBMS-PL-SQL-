/* Program 21: Write a PL/SQL code that accepts a student_id from the user, retrieves the
student's grade from the STUDENT_GRADES table, and prints a message classifying the grade
as follows:
o "Excellent" if the grade is 90 or above.
o "Good" if the grade is between 75 and 89.
o "Pass" if the grade is between 51 and 74.
o "Needs Improvement" if the grade is 50 or below. */

CREATE TABLE student_grades (
    student_id   NUMBER PRIMARY KEY,
    student_name VARCHAR(100),
    grade        NUMBER
);

INSERT INTO student_grades VALUES (1, 'Adi', 95);
INSERT INTO student_grades VALUES (2, 'Bunny', 82);
INSERT INTO student_grades VALUES (3, 'Charlie', 67);
INSERT INTO student_grades VALUES (4, 'David', 45);
INSERT INTO student_grades VALUES (5, 'Puja', 78);
SELECT * FROM student_grades;

DECLARE
    v_student_id   student_grades.student_id%TYPE := &sv_student_id;
    v_grade        student_grades.grade%TYPE;
    v_student_name student_grades.student_name%TYPE;
BEGIN
    SELECT
        grade,
        student_name
    INTO
        v_grade,
        v_student_name
    FROM
        student_grades
    WHERE
        student_id = v_student_id;

    IF v_grade >= 90 THEN
        dbms_output.put_line(v_student_name || ' has an Excellent grade');
    ELSIF v_grade >= 75 THEN
        dbms_output.put_line(v_student_name || ' has a Good grade');
    ELSIF v_grade >= 50 THEN
        dbms_output.put_line(v_student_name || ' has a Pass grade');
    ELSE
        dbms_output.put_line(v_student_name || ' needs Improvement');
    END IF;
END;

