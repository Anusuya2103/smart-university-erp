-- ============================================================
-- Extended Realistic University Data
-- Polytechnic transfers, lateral entries, counselling,
-- hostel, library, placements, grievances, events
-- ============================================================

-- ============================================================
-- MORE STUDENTS (lateral entry sem 3, polytechnic transfers)
-- ============================================================
INSERT INTO students (student_id,roll_no,first_name,last_name,dob,gender,email,phone,dept_id,semester,year_of_join,status) VALUES (seq_student_id.NEXTVAL,'CS008','Aditya','Rao',TO_DATE('2002-04-12','YYYY-MM-DD'),'Male','aditya.rao@student.edu','9876501001',1,6,2022,'active');
INSERT INTO students (student_id,roll_no,first_name,last_name,dob,gender,email,phone,dept_id,semester,year_of_join,status) VALUES (seq_student_id.NEXTVAL,'CS009','Bhavna','Tiwari',TO_DATE('2003-01-08','YYYY-MM-DD'),'Female','bhavna.t@student.edu','9876501002',1,4,2023,'active');
INSERT INTO students (student_id,roll_no,first_name,last_name,dob,gender,email,phone,dept_id,semester,year_of_join,status) VALUES (seq_student_id.NEXTVAL,'CS010','Chirag','Pandey',TO_DATE('2003-06-25','YYYY-MM-DD'),'Male','chirag.p@student.edu','9876501003',1,4,2023,'active');
INSERT INTO students (student_id,roll_no,first_name,last_name,dob,gender,email,phone,dept_id,semester,year_of_join,status) VALUES (seq_student_id.NEXTVAL,'IT005','Deepika','Nair',TO_DATE('2002-11-14','YYYY-MM-DD'),'Female','deepika.n@student.edu','9876501004',2,6,2022,'active');
INSERT INTO students (student_id,roll_no,first_name,last_name,dob,gender,email,phone,dept_id,semester,year_of_join,status) VALUES (seq_student_id.NEXTVAL,'IT006','Farhan','Sheikh',TO_DATE('2003-03-30','YYYY-MM-DD'),'Male','farhan.s@student.edu','9876501005',2,4,2023,'active');
INSERT INTO students (student_id,roll_no,first_name,last_name,dob,gender,email,phone,dept_id,semester,year_of_join,status) VALUES (seq_student_id.NEXTVAL,'ME003','Gaurav','Mishra',TO_DATE('2002-08-19','YYYY-MM-DD'),'Male','gaurav.m@student.edu','9876501006',3,6,2022,'active');
INSERT INTO students (student_id,roll_no,first_name,last_name,dob,gender,email,phone,dept_id,semester,year_of_join,status) VALUES (seq_student_id.NEXTVAL,'ME004','Harini','Subramanian',TO_DATE('2003-05-07','YYYY-MM-DD'),'Female','harini.s@student.edu','9876501007',3,4,2023,'active');
INSERT INTO students (student_id,roll_no,first_name,last_name,dob,gender,email,phone,dept_id,semester,year_of_join,status) VALUES (seq_student_id.NEXTVAL,'EC003','Ishaan','Kapoor',TO_DATE('2002-12-22','YYYY-MM-DD'),'Male','ishaan.k@student.edu','9876501008',4,6,2022,'active');
INSERT INTO students (student_id,roll_no,first_name,last_name,dob,gender,email,phone,dept_id,semester,year_of_join,status) VALUES (seq_student_id.NEXTVAL,'EC004','Jyoti','Bansal',TO_DATE('2003-07-16','YYYY-MM-DD'),'Female','jyoti.b@student.edu','9876501009',4,4,2023,'active');
-- Lateral entry students (joined at sem 3 from polytechnic)
INSERT INTO students (student_id,roll_no,first_name,last_name,dob,gender,email,phone,dept_id,semester,year_of_join,status) VALUES (seq_student_id.NEXTVAL,'CS-LE01','Kiran','Hegde',TO_DATE('2001-09-03','YYYY-MM-DD'),'Male','kiran.h@student.edu','9876501010',1,5,2022,'active');
INSERT INTO students (student_id,roll_no,first_name,last_name,dob,gender,email,phone,dept_id,semester,year_of_join,status) VALUES (seq_student_id.NEXTVAL,'IT-LE01','Lavanya','Reddy',TO_DATE('2001-11-27','YYYY-MM-DD'),'Female','lavanya.r@student.edu','9876501011',2,5,2022,'active');
INSERT INTO students (student_id,roll_no,first_name,last_name,dob,gender,email,phone,dept_id,semester,year_of_join,status) VALUES (seq_student_id.NEXTVAL,'ME-LE01','Manoj','Shetty',TO_DATE('2001-06-14','YYYY-MM-DD'),'Male','manoj.s@student.edu','9876501012',3,5,2022,'active');
INSERT INTO students (student_id,roll_no,first_name,last_name,dob,gender,email,phone,dept_id,semester,year_of_join,status) VALUES (seq_student_id.NEXTVAL,'EC-LE01','Nandini','Kulkarni',TO_DATE('2001-04-08','YYYY-MM-DD'),'Female','nandini.k@student.edu','9876501013',4,5,2022,'active');
-- Transferred students
INSERT INTO students (student_id,roll_no,first_name,last_name,dob,gender,email,phone,dept_id,semester,year_of_join,status) VALUES (seq_student_id.NEXTVAL,'CS-TR01','Omkar','Joshi',TO_DATE('2002-02-18','YYYY-MM-DD'),'Male','omkar.j@student.edu','9876501014',1,6,2022,'active');
INSERT INTO students (student_id,roll_no,first_name,last_name,dob,gender,email,phone,dept_id,semester,year_of_join,status) VALUES (seq_student_id.NEXTVAL,'IT-TR01','Pallavi','Deshmukh',TO_DATE('2002-10-05','YYYY-MM-DD'),'Female','pallavi.d@student.edu','9876501015',2,6,2022,'active');
COMMIT;
SELECT 'Students: '||COUNT(*) FROM students;
