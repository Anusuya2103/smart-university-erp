-- ============================================================
-- Sample Data for University Management System
-- Run this AFTER all tables, sequences, triggers, views are created
-- ============================================================

-- ============================================================
-- DEPARTMENTS (4 departments)
-- ============================================================
INSERT INTO departments (dept_id, dept_name, dept_code, hod_name, budget, established)
VALUES (seq_dept_id.NEXTVAL, 'Computer Science', 'CS', 'Dr. Ramesh Kumar', 5000000, TO_DATE('2010-08-15', 'YYYY-MM-DD'));

INSERT INTO departments (dept_id, dept_name, dept_code, hod_name, budget, established)
VALUES (seq_dept_id.NEXTVAL, 'Information Technology', 'IT', 'Dr. Priya Sharma', 4000000, TO_DATE('2012-06-20', 'YYYY-MM-DD'));

INSERT INTO departments (dept_id, dept_name, dept_code, hod_name, budget, established)
VALUES (seq_dept_id.NEXTVAL, 'Electronics & Communication', 'EC', 'Dr. Suresh Patel', 3500000, TO_DATE('2008-01-10', 'YYYY-MM-DD'));

INSERT INTO departments (dept_id, dept_name, dept_code, hod_name, budget, established)
VALUES (seq_dept_id.NEXTVAL, 'Mechanical Engineering', 'ME', 'Dr. Anil Gupta', 4500000, TO_DATE('2005-07-01', 'YYYY-MM-DD'));

-- ============================================================
-- FACULTY (8 faculty members across departments)
-- ============================================================
INSERT INTO faculty (faculty_id, employee_id, first_name, last_name, email, phone, dept_id, designation, salary, join_date)
VALUES (seq_faculty_id.NEXTVAL, 'EMP201', 'John', 'Davidson', 'john.d@university.edu', '9876543210', 1, 'Professor', 120000, TO_DATE('2015-09-01', 'YYYY-MM-DD'));

INSERT INTO faculty (faculty_id, employee_id, first_name, last_name, email, phone, dept_id, designation, salary, join_date)
VALUES (seq_faculty_id.NEXTVAL, 'EMP202', 'Sarah', 'Williams', 'sarah.w@university.edu', '9876543211', 1, 'Associate Professor', 95000, TO_DATE('2018-01-15', 'YYYY-MM-DD'));

INSERT INTO faculty (faculty_id, employee_id, first_name, last_name, email, phone, dept_id, designation, salary, join_date)
VALUES (seq_faculty_id.NEXTVAL, 'EMP203', 'Michael', 'Brown', 'michael.b@university.edu', '9876543212', 2, 'Assistant Professor', 75000, TO_DATE('2020-07-20', 'YYYY-MM-DD'));

INSERT INTO faculty (faculty_id, employee_id, first_name, last_name, email, phone, dept_id, designation, salary, join_date)
VALUES (seq_faculty_id.NEXTVAL, 'EMP204', 'Anita', 'Desai', 'anita.d@university.edu', '9876543213', 2, 'Associate Professor', 90000, TO_DATE('2017-03-10', 'YYYY-MM-DD'));

INSERT INTO faculty (faculty_id, employee_id, first_name, last_name, email, phone, dept_id, designation, salary, join_date)
VALUES (seq_faculty_id.NEXTVAL, 'EMP205', 'Rajesh', 'Nair', 'rajesh.n@university.edu', '9876543214', 3, 'Professor', 115000, TO_DATE('2013-06-01', 'YYYY-MM-DD'));

INSERT INTO faculty (faculty_id, employee_id, first_name, last_name, email, phone, dept_id, designation, salary, join_date)
VALUES (seq_faculty_id.NEXTVAL, 'EMP206', 'Kavitha', 'Menon', 'kavitha.m@university.edu', '9876543215', 3, 'Assistant Professor', 70000, TO_DATE('2021-08-01', 'YYYY-MM-DD'));

INSERT INTO faculty (faculty_id, employee_id, first_name, last_name, email, phone, dept_id, designation, salary, join_date)
VALUES (seq_faculty_id.NEXTVAL, 'EMP207', 'Deepak', 'Verma', 'deepak.v@university.edu', '9876543216', 4, 'Professor', 110000, TO_DATE('2014-11-15', 'YYYY-MM-DD'));

INSERT INTO faculty (faculty_id, employee_id, first_name, last_name, email, phone, dept_id, designation, salary, join_date)
VALUES (seq_faculty_id.NEXTVAL, 'EMP208', 'Sunita', 'Rao', 'sunita.r@university.edu', '9876543217', 4, 'Associate Professor', 88000, TO_DATE('2019-04-20', 'YYYY-MM-DD'));

-- ============================================================
-- STUDENTS (12 students across departments and semesters)
-- ============================================================
INSERT INTO students (student_id, roll_no, first_name, last_name, dob, gender, email, phone, dept_id, semester, year_of_join, status)
VALUES (seq_student_id.NEXTVAL, 'CS001', 'Amit', 'Kumar', TO_DATE('2003-05-15', 'YYYY-MM-DD'), 'Male', 'amit.kumar@student.edu', '9876543201', 1, 4, 2023, 'active');

INSERT INTO students (student_id, roll_no, first_name, last_name, dob, gender, email, phone, dept_id, semester, year_of_join, status)
VALUES (seq_student_id.NEXTVAL, 'CS002', 'Priya', 'Singh', TO_DATE('2003-08-20', 'YYYY-MM-DD'), 'Female', 'priya.singh@student.edu', '9876543202', 1, 4, 2023, 'active');

INSERT INTO students (student_id, roll_no, first_name, last_name, dob, gender, email, phone, dept_id, semester, year_of_join, status)
VALUES (seq_student_id.NEXTVAL, 'CS003', 'Vikram', 'Malhotra', TO_DATE('2003-11-30', 'YYYY-MM-DD'), 'Male', 'vikram.m@student.edu', '9876543205', 1, 4, 2023, 'active');

INSERT INTO students (student_id, roll_no, first_name, last_name, dob, gender, email, phone, dept_id, semester, year_of_join, status)
VALUES (seq_student_id.NEXTVAL, 'CS004', 'Neha', 'Joshi', TO_DATE('2004-02-14', 'YYYY-MM-DD'), 'Female', 'neha.joshi@student.edu', '9876543206', 1, 2, 2024, 'active');

INSERT INTO students (student_id, roll_no, first_name, last_name, dob, gender, email, phone, dept_id, semester, year_of_join, status)
VALUES (seq_student_id.NEXTVAL, 'IT001', 'Rahul', 'Sharma', TO_DATE('2003-03-10', 'YYYY-MM-DD'), 'Male', 'rahul.sharma@student.edu', '9876543203', 2, 4, 2023, 'active');

INSERT INTO students (student_id, roll_no, first_name, last_name, dob, gender, email, phone, dept_id, semester, year_of_join, status)
VALUES (seq_student_id.NEXTVAL, 'IT002', 'Sneha', 'Agarwal', TO_DATE('2004-01-25', 'YYYY-MM-DD'), 'Female', 'sneha.agarwal@student.edu', '9876543204', 2, 2, 2024, 'active');

INSERT INTO students (student_id, roll_no, first_name, last_name, dob, gender, email, phone, dept_id, semester, year_of_join, status)
VALUES (seq_student_id.NEXTVAL, 'IT003', 'Arjun', 'Pillai', TO_DATE('2003-07-19', 'YYYY-MM-DD'), 'Male', 'arjun.p@student.edu', '9876543218', 2, 4, 2023, 'active');

INSERT INTO students (student_id, roll_no, first_name, last_name, dob, gender, email, phone, dept_id, semester, year_of_join, status)
VALUES (seq_student_id.NEXTVAL, 'EC001', 'Divya', 'Krishnan', TO_DATE('2003-09-05', 'YYYY-MM-DD'), 'Female', 'divya.k@student.edu', '9876543219', 3, 4, 2023, 'active');

INSERT INTO students (student_id, roll_no, first_name, last_name, dob, gender, email, phone, dept_id, semester, year_of_join, status)
VALUES (seq_student_id.NEXTVAL, 'EC002', 'Karan', 'Mehta', TO_DATE('2004-04-22', 'YYYY-MM-DD'), 'Male', 'karan.m@student.edu', '9876543220', 3, 2, 2024, 'active');

INSERT INTO students (student_id, roll_no, first_name, last_name, dob, gender, email, phone, dept_id, semester, year_of_join, status)
VALUES (seq_student_id.NEXTVAL, 'ME001', 'Suraj', 'Patil', TO_DATE('2003-12-01', 'YYYY-MM-DD'), 'Male', 'suraj.p@student.edu', '9876543221', 4, 4, 2023, 'active');

INSERT INTO students (student_id, roll_no, first_name, last_name, dob, gender, email, phone, dept_id, semester, year_of_join, status)
VALUES (seq_student_id.NEXTVAL, 'ME002', 'Pooja', 'Iyer', TO_DATE('2004-06-17', 'YYYY-MM-DD'), 'Female', 'pooja.i@student.edu', '9876543222', 4, 2, 2024, 'active');

INSERT INTO students (student_id, roll_no, first_name, last_name, dob, gender, email, phone, dept_id, semester, year_of_join, status)
VALUES (seq_student_id.NEXTVAL, 'CS005', 'Rohan', 'Das', TO_DATE('2003-10-08', 'YYYY-MM-DD'), 'Male', 'rohan.das@student.edu', '9876543223', 1, 4, 2023, 'active');

-- ============================================================
-- COURSES (10 courses across departments)
-- ============================================================
INSERT INTO courses (course_id, course_code, course_name, dept_id, credits, semester, course_type, max_students)
VALUES (seq_course_id.NEXTVAL, 'CS301', 'Database Management Systems', 1, 4, 4, 'Core', 60);

INSERT INTO courses (course_id, course_code, course_name, dept_id, credits, semester, course_type, max_students)
VALUES (seq_course_id.NEXTVAL, 'CS302', 'Data Structures & Algorithms', 1, 4, 4, 'Core', 60);

INSERT INTO courses (course_id, course_code, course_name, dept_id, credits, semester, course_type, max_students)
VALUES (seq_course_id.NEXTVAL, 'CS201', 'Programming Fundamentals', 1, 3, 2, 'Foundation', 60);

INSERT INTO courses (course_id, course_code, course_name, dept_id, credits, semester, course_type, max_students)
VALUES (seq_course_id.NEXTVAL, 'CS303', 'Operating Systems', 1, 4, 4, 'Core', 60);

INSERT INTO courses (course_id, course_code, course_name, dept_id, credits, semester, course_type, max_students)
VALUES (seq_course_id.NEXTVAL, 'IT301', 'Web Technologies', 2, 3, 4, 'Core', 50);

INSERT INTO courses (course_id, course_code, course_name, dept_id, credits, semester, course_type, max_students)
VALUES (seq_course_id.NEXTVAL, 'IT302', 'Network Security', 2, 4, 4, 'Core', 50);

INSERT INTO courses (course_id, course_code, course_name, dept_id, credits, semester, course_type, max_students)
VALUES (seq_course_id.NEXTVAL, 'IT201', 'Computer Networks', 2, 3, 2, 'Foundation', 50);

INSERT INTO courses (course_id, course_code, course_name, dept_id, credits, semester, course_type, max_students)
VALUES (seq_course_id.NEXTVAL, 'EC301', 'Digital Signal Processing', 3, 4, 4, 'Core', 45);

INSERT INTO courses (course_id, course_code, course_name, dept_id, credits, semester, course_type, max_students)
VALUES (seq_course_id.NEXTVAL, 'EC302', 'VLSI Design', 3, 4, 4, 'Core', 45);

INSERT INTO courses (course_id, course_code, course_name, dept_id, credits, semester, course_type, max_students)
VALUES (seq_course_id.NEXTVAL, 'ME301', 'Thermodynamics', 4, 4, 4, 'Core', 55);


-- ============================================================
-- ENROLLMENTS (students enrolled in courses)
-- ============================================================
-- CS students (sem 4) -> CS301, CS302, CS303
INSERT INTO enrollments (enrollment_id, student_id, course_id, faculty_id, academic_year, semester, enroll_date, status)
VALUES (seq_enroll_id.NEXTVAL, 1001, 301, 201, '2025-26', 4, TO_DATE('2025-01-10', 'YYYY-MM-DD'), 'enrolled');
INSERT INTO enrollments (enrollment_id, student_id, course_id, faculty_id, academic_year, semester, enroll_date, status)
VALUES (seq_enroll_id.NEXTVAL, 1001, 302, 202, '2025-26', 4, TO_DATE('2025-01-10', 'YYYY-MM-DD'), 'enrolled');
INSERT INTO enrollments (enrollment_id, student_id, course_id, faculty_id, academic_year, semester, enroll_date, status)
VALUES (seq_enroll_id.NEXTVAL, 1001, 304, 201, '2025-26', 4, TO_DATE('2025-01-10', 'YYYY-MM-DD'), 'enrolled');

INSERT INTO enrollments (enrollment_id, student_id, course_id, faculty_id, academic_year, semester, enroll_date, status)
VALUES (seq_enroll_id.NEXTVAL, 1002, 301, 201, '2025-26', 4, TO_DATE('2025-01-10', 'YYYY-MM-DD'), 'enrolled');
INSERT INTO enrollments (enrollment_id, student_id, course_id, faculty_id, academic_year, semester, enroll_date, status)
VALUES (seq_enroll_id.NEXTVAL, 1002, 302, 202, '2025-26', 4, TO_DATE('2025-01-10', 'YYYY-MM-DD'), 'enrolled');
INSERT INTO enrollments (enrollment_id, student_id, course_id, faculty_id, academic_year, semester, enroll_date, status)
VALUES (seq_enroll_id.NEXTVAL, 1002, 304, 201, '2025-26', 4, TO_DATE('2025-01-10', 'YYYY-MM-DD'), 'enrolled');

INSERT INTO enrollments (enrollment_id, student_id, course_id, faculty_id, academic_year, semester, enroll_date, status)
VALUES (seq_enroll_id.NEXTVAL, 1003, 301, 201, '2025-26', 4, TO_DATE('2025-01-10', 'YYYY-MM-DD'), 'enrolled');
INSERT INTO enrollments (enrollment_id, student_id, course_id, faculty_id, academic_year, semester, enroll_date, status)
VALUES (seq_enroll_id.NEXTVAL, 1003, 302, 202, '2025-26', 4, TO_DATE('2025-01-10', 'YYYY-MM-DD'), 'enrolled');

INSERT INTO enrollments (enrollment_id, student_id, course_id, faculty_id, academic_year, semester, enroll_date, status)
VALUES (seq_enroll_id.NEXTVAL, 1012, 301, 201, '2025-26', 4, TO_DATE('2025-01-10', 'YYYY-MM-DD'), 'enrolled');
INSERT INTO enrollments (enrollment_id, student_id, course_id, faculty_id, academic_year, semester, enroll_date, status)
VALUES (seq_enroll_id.NEXTVAL, 1012, 302, 202, '2025-26', 4, TO_DATE('2025-01-10', 'YYYY-MM-DD'), 'enrolled');

-- CS sem 2 student -> CS201
INSERT INTO enrollments (enrollment_id, student_id, course_id, faculty_id, academic_year, semester, enroll_date, status)
VALUES (seq_enroll_id.NEXTVAL, 1004, 303, 202, '2025-26', 2, TO_DATE('2025-01-10', 'YYYY-MM-DD'), 'enrolled');

-- IT students (sem 4) -> IT301, IT302
INSERT INTO enrollments (enrollment_id, student_id, course_id, faculty_id, academic_year, semester, enroll_date, status)
VALUES (seq_enroll_id.NEXTVAL, 1005, 305, 203, '2025-26', 4, TO_DATE('2025-01-10', 'YYYY-MM-DD'), 'enrolled');
INSERT INTO enrollments (enrollment_id, student_id, course_id, faculty_id, academic_year, semester, enroll_date, status)
VALUES (seq_enroll_id.NEXTVAL, 1005, 306, 204, '2025-26', 4, TO_DATE('2025-01-10', 'YYYY-MM-DD'), 'enrolled');

INSERT INTO enrollments (enrollment_id, student_id, course_id, faculty_id, academic_year, semester, enroll_date, status)
VALUES (seq_enroll_id.NEXTVAL, 1007, 305, 203, '2025-26', 4, TO_DATE('2025-01-10', 'YYYY-MM-DD'), 'enrolled');
INSERT INTO enrollments (enrollment_id, student_id, course_id, faculty_id, academic_year, semester, enroll_date, status)
VALUES (seq_enroll_id.NEXTVAL, 1007, 306, 204, '2025-26', 4, TO_DATE('2025-01-10', 'YYYY-MM-DD'), 'enrolled');

-- IT sem 2 -> IT201
INSERT INTO enrollments (enrollment_id, student_id, course_id, faculty_id, academic_year, semester, enroll_date, status)
VALUES (seq_enroll_id.NEXTVAL, 1006, 307, 203, '2025-26', 2, TO_DATE('2025-01-10', 'YYYY-MM-DD'), 'enrolled');

-- EC students -> EC301, EC302
INSERT INTO enrollments (enrollment_id, student_id, course_id, faculty_id, academic_year, semester, enroll_date, status)
VALUES (seq_enroll_id.NEXTVAL, 1008, 308, 205, '2025-26', 4, TO_DATE('2025-01-10', 'YYYY-MM-DD'), 'enrolled');
INSERT INTO enrollments (enrollment_id, student_id, course_id, faculty_id, academic_year, semester, enroll_date, status)
VALUES (seq_enroll_id.NEXTVAL, 1008, 309, 206, '2025-26', 4, TO_DATE('2025-01-10', 'YYYY-MM-DD'), 'enrolled');

-- ME students -> ME301
INSERT INTO enrollments (enrollment_id, student_id, course_id, faculty_id, academic_year, semester, enroll_date, status)
VALUES (seq_enroll_id.NEXTVAL, 1010, 310, 207, '2025-26', 4, TO_DATE('2025-01-10', 'YYYY-MM-DD'), 'enrolled');

-- ============================================================
-- EXAM RESULTS (grades auto-set by trg_auto_grade trigger)
-- ============================================================
-- CS001 - Amit Kumar
INSERT INTO exam_results (result_id, student_id, course_id, exam_type, marks_obtained, max_marks, semester, academic_year, exam_date)
VALUES (seq_result_id.NEXTVAL, 1001, 301, 'final', 85, 100, 4, '2025-26', TO_DATE('2025-11-15', 'YYYY-MM-DD'));
INSERT INTO exam_results (result_id, student_id, course_id, exam_type, marks_obtained, max_marks, semester, academic_year, exam_date)
VALUES (seq_result_id.NEXTVAL, 1001, 302, 'final', 78, 100, 4, '2025-26', TO_DATE('2025-11-16', 'YYYY-MM-DD'));
INSERT INTO exam_results (result_id, student_id, course_id, exam_type, marks_obtained, max_marks, semester, academic_year, exam_date)
VALUES (seq_result_id.NEXTVAL, 1001, 304, 'final', 91, 100, 4, '2025-26', TO_DATE('2025-11-17', 'YYYY-MM-DD'));

-- CS002 - Priya Singh
INSERT INTO exam_results (result_id, student_id, course_id, exam_type, marks_obtained, max_marks, semester, academic_year, exam_date)
VALUES (seq_result_id.NEXTVAL, 1002, 301, 'final', 92, 100, 4, '2025-26', TO_DATE('2025-11-15', 'YYYY-MM-DD'));
INSERT INTO exam_results (result_id, student_id, course_id, exam_type, marks_obtained, max_marks, semester, academic_year, exam_date)
VALUES (seq_result_id.NEXTVAL, 1002, 302, 'final', 88, 100, 4, '2025-26', TO_DATE('2025-11-16', 'YYYY-MM-DD'));
INSERT INTO exam_results (result_id, student_id, course_id, exam_type, marks_obtained, max_marks, semester, academic_year, exam_date)
VALUES (seq_result_id.NEXTVAL, 1002, 304, 'final', 95, 100, 4, '2025-26', TO_DATE('2025-11-17', 'YYYY-MM-DD'));

-- CS003 - Vikram Malhotra
INSERT INTO exam_results (result_id, student_id, course_id, exam_type, marks_obtained, max_marks, semester, academic_year, exam_date)
VALUES (seq_result_id.NEXTVAL, 1003, 301, 'final', 55, 100, 4, '2025-26', TO_DATE('2025-11-15', 'YYYY-MM-DD'));
INSERT INTO exam_results (result_id, student_id, course_id, exam_type, marks_obtained, max_marks, semester, academic_year, exam_date)
VALUES (seq_result_id.NEXTVAL, 1003, 302, 'final', 35, 100, 4, '2025-26', TO_DATE('2025-11-16', 'YYYY-MM-DD'));

-- CS004 - Neha Joshi (sem 2)
INSERT INTO exam_results (result_id, student_id, course_id, exam_type, marks_obtained, max_marks, semester, academic_year, exam_date)
VALUES (seq_result_id.NEXTVAL, 1004, 303, 'final', 72, 100, 2, '2025-26', TO_DATE('2025-05-10', 'YYYY-MM-DD'));

-- IT001 - Rahul Sharma
INSERT INTO exam_results (result_id, student_id, course_id, exam_type, marks_obtained, max_marks, semester, academic_year, exam_date)
VALUES (seq_result_id.NEXTVAL, 1005, 305, 'final', 80, 100, 4, '2025-26', TO_DATE('2025-11-15', 'YYYY-MM-DD'));
INSERT INTO exam_results (result_id, student_id, course_id, exam_type, marks_obtained, max_marks, semester, academic_year, exam_date)
VALUES (seq_result_id.NEXTVAL, 1005, 306, 'final', 67, 100, 4, '2025-26', TO_DATE('2025-11-16', 'YYYY-MM-DD'));

-- IT002 - Sneha Agarwal (sem 2)
INSERT INTO exam_results (result_id, student_id, course_id, exam_type, marks_obtained, max_marks, semester, academic_year, exam_date)
VALUES (seq_result_id.NEXTVAL, 1006, 307, 'final', 88, 100, 2, '2025-26', TO_DATE('2025-05-10', 'YYYY-MM-DD'));

-- IT003 - Arjun Pillai
INSERT INTO exam_results (result_id, student_id, course_id, exam_type, marks_obtained, max_marks, semester, academic_year, exam_date)
VALUES (seq_result_id.NEXTVAL, 1007, 305, 'final', 45, 100, 4, '2025-26', TO_DATE('2025-11-15', 'YYYY-MM-DD'));
INSERT INTO exam_results (result_id, student_id, course_id, exam_type, marks_obtained, max_marks, semester, academic_year, exam_date)
VALUES (seq_result_id.NEXTVAL, 1007, 306, 'final', 38, 100, 4, '2025-26', TO_DATE('2025-11-16', 'YYYY-MM-DD'));

-- EC001 - Divya Krishnan
INSERT INTO exam_results (result_id, student_id, course_id, exam_type, marks_obtained, max_marks, semester, academic_year, exam_date)
VALUES (seq_result_id.NEXTVAL, 1008, 308, 'final', 76, 100, 4, '2025-26', TO_DATE('2025-11-15', 'YYYY-MM-DD'));
INSERT INTO exam_results (result_id, student_id, course_id, exam_type, marks_obtained, max_marks, semester, academic_year, exam_date)
VALUES (seq_result_id.NEXTVAL, 1008, 309, 'final', 83, 100, 4, '2025-26', TO_DATE('2025-11-16', 'YYYY-MM-DD'));

-- ME001 - Suraj Patil
INSERT INTO exam_results (result_id, student_id, course_id, exam_type, marks_obtained, max_marks, semester, academic_year, exam_date)
VALUES (seq_result_id.NEXTVAL, 1010, 310, 'final', 62, 100, 4, '2025-26', TO_DATE('2025-11-15', 'YYYY-MM-DD'));

-- CS005 - Rohan Das
INSERT INTO exam_results (result_id, student_id, course_id, exam_type, marks_obtained, max_marks, semester, academic_year, exam_date)
VALUES (seq_result_id.NEXTVAL, 1012, 301, 'final', 70, 100, 4, '2025-26', TO_DATE('2025-11-15', 'YYYY-MM-DD'));
INSERT INTO exam_results (result_id, student_id, course_id, exam_type, marks_obtained, max_marks, semester, academic_year, exam_date)
VALUES (seq_result_id.NEXTVAL, 1012, 302, 'final', 65, 100, 4, '2025-26', TO_DATE('2025-11-16', 'YYYY-MM-DD'));


-- ============================================================
-- FEES (mix of paid, pending, overdue for all students)
-- ============================================================
-- Sem 4 students - Tuition Fee
INSERT INTO fees (fee_id, student_id, fee_type, amount, due_date, paid_date, status, academic_year)
VALUES (seq_fee_id.NEXTVAL, 1001, 'Tuition Fee', 50000, TO_DATE('2025-07-31', 'YYYY-MM-DD'), TO_DATE('2025-07-25', 'YYYY-MM-DD'), 'paid', '2025-26');

INSERT INTO fees (fee_id, student_id, fee_type, amount, due_date, paid_date, status, academic_year)
VALUES (seq_fee_id.NEXTVAL, 1002, 'Tuition Fee', 50000, TO_DATE('2025-07-31', 'YYYY-MM-DD'), NULL, 'overdue', '2025-26');

INSERT INTO fees (fee_id, student_id, fee_type, amount, due_date, paid_date, status, academic_year)
VALUES (seq_fee_id.NEXTVAL, 1003, 'Tuition Fee', 50000, TO_DATE('2025-07-31', 'YYYY-MM-DD'), NULL, 'overdue', '2025-26');

INSERT INTO fees (fee_id, student_id, fee_type, amount, due_date, paid_date, status, academic_year)
VALUES (seq_fee_id.NEXTVAL, 1005, 'Tuition Fee', 45000, TO_DATE('2025-07-31', 'YYYY-MM-DD'), TO_DATE('2025-07-20', 'YYYY-MM-DD'), 'paid', '2025-26');

INSERT INTO fees (fee_id, student_id, fee_type, amount, due_date, paid_date, status, academic_year)
VALUES (seq_fee_id.NEXTVAL, 1007, 'Tuition Fee', 45000, TO_DATE('2025-07-31', 'YYYY-MM-DD'), NULL, 'overdue', '2025-26');

INSERT INTO fees (fee_id, student_id, fee_type, amount, due_date, paid_date, status, academic_year)
VALUES (seq_fee_id.NEXTVAL, 1008, 'Tuition Fee', 42000, TO_DATE('2025-07-31', 'YYYY-MM-DD'), TO_DATE('2025-07-28', 'YYYY-MM-DD'), 'paid', '2025-26');

INSERT INTO fees (fee_id, student_id, fee_type, amount, due_date, paid_date, status, academic_year)
VALUES (seq_fee_id.NEXTVAL, 1010, 'Tuition Fee', 48000, TO_DATE('2025-07-31', 'YYYY-MM-DD'), NULL, 'overdue', '2025-26');

INSERT INTO fees (fee_id, student_id, fee_type, amount, due_date, paid_date, status, academic_year)
VALUES (seq_fee_id.NEXTVAL, 1012, 'Tuition Fee', 50000, TO_DATE('2025-07-31', 'YYYY-MM-DD'), TO_DATE('2025-07-30', 'YYYY-MM-DD'), 'paid', '2025-26');

-- Sem 2 students - Tuition Fee (pending, not yet due)
INSERT INTO fees (fee_id, student_id, fee_type, amount, due_date, paid_date, status, academic_year)
VALUES (seq_fee_id.NEXTVAL, 1004, 'Tuition Fee', 50000, TO_DATE('2026-01-31', 'YYYY-MM-DD'), NULL, 'pending', '2025-26');

INSERT INTO fees (fee_id, student_id, fee_type, amount, due_date, paid_date, status, academic_year)
VALUES (seq_fee_id.NEXTVAL, 1006, 'Tuition Fee', 45000, TO_DATE('2026-01-31', 'YYYY-MM-DD'), NULL, 'pending', '2025-26');

INSERT INTO fees (fee_id, student_id, fee_type, amount, due_date, paid_date, status, academic_year)
VALUES (seq_fee_id.NEXTVAL, 1009, 'Tuition Fee', 42000, TO_DATE('2026-01-31', 'YYYY-MM-DD'), NULL, 'pending', '2025-26');

INSERT INTO fees (fee_id, student_id, fee_type, amount, due_date, paid_date, status, academic_year)
VALUES (seq_fee_id.NEXTVAL, 1011, 'Tuition Fee', 48000, TO_DATE('2026-01-31', 'YYYY-MM-DD'), NULL, 'pending', '2025-26');

-- Exam Fee for all sem 4 students
INSERT INTO fees (fee_id, student_id, fee_type, amount, due_date, paid_date, status, academic_year)
VALUES (seq_fee_id.NEXTVAL, 1001, 'Exam Fee', 5000, TO_DATE('2025-10-31', 'YYYY-MM-DD'), TO_DATE('2025-10-20', 'YYYY-MM-DD'), 'paid', '2025-26');

INSERT INTO fees (fee_id, student_id, fee_type, amount, due_date, paid_date, status, academic_year)
VALUES (seq_fee_id.NEXTVAL, 1002, 'Exam Fee', 5000, TO_DATE('2025-10-31', 'YYYY-MM-DD'), NULL, 'overdue', '2025-26');

INSERT INTO fees (fee_id, student_id, fee_type, amount, due_date, paid_date, status, academic_year)
VALUES (seq_fee_id.NEXTVAL, 1005, 'Exam Fee', 5000, TO_DATE('2025-10-31', 'YYYY-MM-DD'), TO_DATE('2025-10-25', 'YYYY-MM-DD'), 'paid', '2025-26');

INSERT INTO fees (fee_id, student_id, fee_type, amount, due_date, paid_date, status, academic_year)
VALUES (seq_fee_id.NEXTVAL, 1008, 'Exam Fee', 5000, TO_DATE('2025-10-31', 'YYYY-MM-DD'), TO_DATE('2025-10-15', 'YYYY-MM-DD'), 'paid', '2025-26');

-- ============================================================
-- TIMETABLE
-- ============================================================
INSERT INTO timetable (slot_id, course_id, faculty_id, room_no, day_of_week, start_time, end_time, academic_year, semester)
VALUES (seq_timetable_id.NEXTVAL, 301, 201, 'LAB-101', 'Monday', '09:00', '10:30', '2025-26', 4);

INSERT INTO timetable (slot_id, course_id, faculty_id, room_no, day_of_week, start_time, end_time, academic_year, semester)
VALUES (seq_timetable_id.NEXTVAL, 302, 202, 'ROOM-201', 'Tuesday', '11:00', '12:30', '2025-26', 4);

INSERT INTO timetable (slot_id, course_id, faculty_id, room_no, day_of_week, start_time, end_time, academic_year, semester)
VALUES (seq_timetable_id.NEXTVAL, 304, 201, 'ROOM-202', 'Wednesday', '09:00', '10:30', '2025-26', 4);

INSERT INTO timetable (slot_id, course_id, faculty_id, room_no, day_of_week, start_time, end_time, academic_year, semester)
VALUES (seq_timetable_id.NEXTVAL, 303, 202, 'ROOM-101', 'Thursday', '14:00', '15:30', '2025-26', 2);

INSERT INTO timetable (slot_id, course_id, faculty_id, room_no, day_of_week, start_time, end_time, academic_year, semester)
VALUES (seq_timetable_id.NEXTVAL, 305, 203, 'LAB-201', 'Monday', '11:00', '12:30', '2025-26', 4);

INSERT INTO timetable (slot_id, course_id, faculty_id, room_no, day_of_week, start_time, end_time, academic_year, semester)
VALUES (seq_timetable_id.NEXTVAL, 306, 204, 'ROOM-301', 'Wednesday', '14:00', '15:30', '2025-26', 4);

INSERT INTO timetable (slot_id, course_id, faculty_id, room_no, day_of_week, start_time, end_time, academic_year, semester)
VALUES (seq_timetable_id.NEXTVAL, 308, 205, 'LAB-301', 'Tuesday', '09:00', '10:30', '2025-26', 4);

INSERT INTO timetable (slot_id, course_id, faculty_id, room_no, day_of_week, start_time, end_time, academic_year, semester)
VALUES (seq_timetable_id.NEXTVAL, 310, 207, 'ROOM-401', 'Friday', '09:00', '10:30', '2025-26', 4);

-- ============================================================
-- ATTENDANCE (multiple dates per student per course)
-- ============================================================
-- CS001 - Amit Kumar (good attendance)
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1001, 301, TO_DATE('2025-01-15', 'YYYY-MM-DD'), 1, 201);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1001, 301, TO_DATE('2025-01-22', 'YYYY-MM-DD'), 1, 201);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1001, 301, TO_DATE('2025-01-29', 'YYYY-MM-DD'), 1, 201);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1001, 301, TO_DATE('2025-02-05', 'YYYY-MM-DD'), 0, 201);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1001, 302, TO_DATE('2025-01-16', 'YYYY-MM-DD'), 1, 202);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1001, 302, TO_DATE('2025-01-23', 'YYYY-MM-DD'), 1, 202);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1001, 302, TO_DATE('2025-01-30', 'YYYY-MM-DD'), 1, 202);

-- CS002 - Priya Singh (excellent attendance)
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1002, 301, TO_DATE('2025-01-15', 'YYYY-MM-DD'), 1, 201);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1002, 301, TO_DATE('2025-01-22', 'YYYY-MM-DD'), 1, 201);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1002, 301, TO_DATE('2025-01-29', 'YYYY-MM-DD'), 1, 201);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1002, 301, TO_DATE('2025-02-05', 'YYYY-MM-DD'), 1, 201);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1002, 302, TO_DATE('2025-01-16', 'YYYY-MM-DD'), 1, 202);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1002, 302, TO_DATE('2025-01-23', 'YYYY-MM-DD'), 1, 202);

-- CS003 - Vikram Malhotra (poor attendance - at risk)
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1003, 301, TO_DATE('2025-01-15', 'YYYY-MM-DD'), 0, 201);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1003, 301, TO_DATE('2025-01-22', 'YYYY-MM-DD'), 0, 201);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1003, 301, TO_DATE('2025-01-29', 'YYYY-MM-DD'), 1, 201);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1003, 302, TO_DATE('2025-01-16', 'YYYY-MM-DD'), 0, 202);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1003, 302, TO_DATE('2025-01-23', 'YYYY-MM-DD'), 0, 202);

-- IT001 - Rahul Sharma
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1005, 305, TO_DATE('2025-01-15', 'YYYY-MM-DD'), 1, 203);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1005, 305, TO_DATE('2025-01-22', 'YYYY-MM-DD'), 1, 203);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1005, 305, TO_DATE('2025-01-29', 'YYYY-MM-DD'), 1, 203);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1005, 306, TO_DATE('2025-01-17', 'YYYY-MM-DD'), 1, 204);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1005, 306, TO_DATE('2025-01-24', 'YYYY-MM-DD'), 0, 204);

-- IT003 - Arjun Pillai (at risk - low marks and attendance)
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1007, 305, TO_DATE('2025-01-15', 'YYYY-MM-DD'), 0, 203);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1007, 305, TO_DATE('2025-01-22', 'YYYY-MM-DD'), 0, 203);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1007, 305, TO_DATE('2025-01-29', 'YYYY-MM-DD'), 1, 203);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1007, 306, TO_DATE('2025-01-17', 'YYYY-MM-DD'), 0, 204);

-- EC001 - Divya Krishnan
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1008, 308, TO_DATE('2025-01-16', 'YYYY-MM-DD'), 1, 205);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1008, 308, TO_DATE('2025-01-23', 'YYYY-MM-DD'), 1, 205);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1008, 308, TO_DATE('2025-01-30', 'YYYY-MM-DD'), 1, 205);

-- ME001 - Suraj Patil
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1010, 310, TO_DATE('2025-01-17', 'YYYY-MM-DD'), 1, 207);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1010, 310, TO_DATE('2025-01-24', 'YYYY-MM-DD'), 1, 207);
INSERT INTO attendance (att_id, student_id, course_id, att_date, is_present, marked_by) VALUES (seq_att_id.NEXTVAL, 1010, 310, TO_DATE('2025-01-31', 'YYYY-MM-DD'), 0, 207);

-- ============================================================
-- AI RISK SCORES (for at-risk students)
-- ============================================================
INSERT INTO ai_risk_scores (risk_id, student_id, risk_score, risk_level, factors, generated_at, reviewed_by)
VALUES (seq_risk_id.NEXTVAL, 1003, 82.5, 'High', 'Low attendance (40%), Failed DSA (35/100), Fee overdue', SYSTIMESTAMP, 201);

INSERT INTO ai_risk_scores (risk_id, student_id, risk_score, risk_level, factors, generated_at, reviewed_by)
VALUES (seq_risk_id.NEXTVAL, 1007, 78.0, 'High', 'Low attendance (25%), Low marks in Web Tech (45/100), Fee overdue', SYSTIMESTAMP, 203);

INSERT INTO ai_risk_scores (risk_id, student_id, risk_score, risk_level, factors, generated_at, reviewed_by)
VALUES (seq_risk_id.NEXTVAL, 1010, 45.0, 'Medium', 'Moderate marks in Thermodynamics (62/100), Fee overdue', SYSTIMESTAMP, 207);

INSERT INTO ai_risk_scores (risk_id, student_id, risk_score, risk_level, factors, generated_at, reviewed_by)
VALUES (seq_risk_id.NEXTVAL, 1002, 10.0, 'Low', 'Excellent performance, all fees paid', SYSTIMESTAMP, 201);

-- ============================================================
-- COMMIT ALL CHANGES
-- ============================================================
COMMIT;

-- ============================================================
-- VERIFY DATA
-- ============================================================
SELECT 'Departments : ' || COUNT(*) AS summary FROM departments;
SELECT 'Faculty     : ' || COUNT(*) AS summary FROM faculty;
SELECT 'Students    : ' || COUNT(*) AS summary FROM students;
SELECT 'Courses     : ' || COUNT(*) AS summary FROM courses;
SELECT 'Enrollments : ' || COUNT(*) AS summary FROM enrollments;
SELECT 'Exam Results: ' || COUNT(*) AS summary FROM exam_results;
SELECT 'Fees        : ' || COUNT(*) AS summary FROM fees;
SELECT 'Timetable   : ' || COUNT(*) AS summary FROM timetable;
SELECT 'Attendance  : ' || COUNT(*) AS summary FROM attendance;
SELECT 'Risk Scores : ' || COUNT(*) AS summary FROM ai_risk_scores;
