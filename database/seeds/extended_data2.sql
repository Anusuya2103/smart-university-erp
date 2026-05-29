-- ============================================================
-- STUDENT TRANSFERS (polytechnic lateral entries)
-- ============================================================
INSERT INTO student_transfers VALUES (seq_transfer_id.NEXTVAL,1029,'lateral_entry','Government Polytechnic Bangalore','Diploma in Computer Science',6,3,TO_DATE('2022-07-15','YYYY-MM-DD'),'Lateral entry after diploma',201,'approved',1,SYSTIMESTAMP);
INSERT INTO student_transfers VALUES (seq_transfer_id.NEXTVAL,1030,'lateral_entry','Sri Jayachamarajendra Polytechnic','Diploma in IT',6,3,TO_DATE('2022-07-15','YYYY-MM-DD'),'Lateral entry after diploma',203,'approved',1,SYSTIMESTAMP);
INSERT INTO student_transfers VALUES (seq_transfer_id.NEXTVAL,1031,'lateral_entry','KLE Polytechnic Hubli','Diploma in Mechanical',6,3,TO_DATE('2022-07-15','YYYY-MM-DD'),'Lateral entry after diploma',205,'approved',1,SYSTIMESTAMP);
INSERT INTO student_transfers VALUES (seq_transfer_id.NEXTVAL,1032,'lateral_entry','BVB Polytechnic','Diploma in Electronics',6,3,TO_DATE('2022-07-15','YYYY-MM-DD'),'Lateral entry after diploma',207,'approved',1,SYSTIMESTAMP);
INSERT INTO student_transfers VALUES (seq_transfer_id.NEXTVAL,1033,'inter_college','RV College of Engineering','B.E. Computer Science',5,6,TO_DATE('2022-08-01','YYYY-MM-DD'),'Family relocation to city',201,'approved',1,SYSTIMESTAMP);
INSERT INTO student_transfers VALUES (seq_transfer_id.NEXTVAL,1034,'inter_college','PES University','B.Tech IT',5,6,TO_DATE('2022-08-01','YYYY-MM-DD'),'Transfer on medical grounds',203,'approved',1,SYSTIMESTAMP);
INSERT INTO student_transfers VALUES (seq_transfer_id.NEXTVAL,1003,'polytechnic','City Polytechnic','Diploma in CS',4,1,TO_DATE('2023-07-20','YYYY-MM-DD'),'Upgraded to degree program',201,'approved',1,SYSTIMESTAMP);
COMMIT;

-- ============================================================
-- COUNSELLING SESSIONS
-- ============================================================
INSERT INTO counselling_sessions VALUES (seq_session_id.NEXTVAL,1003,201,TO_DATE('2025-02-10','YYYY-MM-DD'),'academic','Failing DSA, poor attendance. Student stressed about backlogs.','Advised to attend extra classes, provided study material. Referred to peer tutoring.',TO_DATE('2025-03-10','YYYY-MM-DD'),'follow_up',SYSTIMESTAMP);
INSERT INTO counselling_sessions VALUES (seq_session_id.NEXTVAL,1007,203,TO_DATE('2025-02-12','YYYY-MM-DD'),'academic','Low marks in Web Tech and Network Security. Struggling with concepts.','Suggested online resources, assigned mentor student.',TO_DATE('2025-03-12','YYYY-MM-DD'),'follow_up',SYSTIMESTAMP);
INSERT INTO counselling_sessions VALUES (seq_session_id.NEXTVAL,1003,201,TO_DATE('2025-03-15','YYYY-MM-DD'),'mental_health','Anxiety about exams, not sleeping well.','Referred to college counsellor. Suggested stress management techniques.',NULL,'resolved',SYSTIMESTAMP);
INSERT INTO counselling_sessions VALUES (seq_session_id.NEXTVAL,1016,201,TO_DATE('2025-02-20','YYYY-MM-DD'),'academic','Missing classes frequently. Attendance below 75%.','Parents informed. Student counselled about attendance policy.',TO_DATE('2025-03-20','YYYY-MM-DD'),'open',SYSTIMESTAMP);
INSERT INTO counselling_sessions VALUES (seq_session_id.NEXTVAL,1013,205,TO_DATE('2025-03-01','YYYY-MM-DD'),'career','Unsure about career path after graduation.','Discussed options: GATE, placements, higher studies. Provided career guidance material.',NULL,'resolved',SYSTIMESTAMP);
INSERT INTO counselling_sessions VALUES (seq_session_id.NEXTVAL,1015,201,TO_DATE('2025-01-20','YYYY-MM-DD'),'career','Interested in AI/ML research. Wants guidance on higher studies.','Advised to apply for M.Tech/MS programs. Shared list of top universities.',NULL,'resolved',SYSTIMESTAMP);
INSERT INTO counselling_sessions VALUES (seq_session_id.NEXTVAL,1029,201,TO_DATE('2025-02-05','YYYY-MM-DD'),'academic','Lateral entry student struggling with theory subjects not covered in diploma.','Provided bridge course material. Assigned senior student as mentor.',TO_DATE('2025-03-05','YYYY-MM-DD'),'resolved',SYSTIMESTAMP);
INSERT INTO counselling_sessions VALUES (seq_session_id.NEXTVAL,1033,201,TO_DATE('2025-02-08','YYYY-MM-DD'),'personal','Transfer student feeling isolated, difficulty adjusting to new college.','Introduced to student buddy program. Encouraged to join clubs.',NULL,'resolved',SYSTIMESTAMP);
INSERT INTO counselling_sessions VALUES (seq_session_id.NEXTVAL,1005,203,TO_DATE('2025-03-10','YYYY-MM-DD'),'academic','Failed Network Security. Wants to understand re-exam process.','Explained supplementary exam process. Provided study plan.',NULL,'resolved',SYSTIMESTAMP);
INSERT INTO counselling_sessions VALUES (seq_session_id.NEXTVAL,1021,202,TO_DATE('2025-03-20','YYYY-MM-DD'),'personal','Financial difficulties affecting studies.','Informed about scholarship schemes. Helped fill scholarship application.',NULL,'resolved',SYSTIMESTAMP);
COMMIT;

-- ============================================================
-- HOSTEL ALLOTMENTS
-- ============================================================
INSERT INTO hostel_allotments VALUES (seq_hostel_id.NEXTVAL,1001,'Boys Hostel A','A-101','double',1,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),NULL,3500,'active',SYSTIMESTAMP);
INSERT INTO hostel_allotments VALUES (seq_hostel_id.NEXTVAL,1003,'Boys Hostel A','A-102','double',1,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),NULL,3500,'active',SYSTIMESTAMP);
INSERT INTO hostel_allotments VALUES (seq_hostel_id.NEXTVAL,1005,'Boys Hostel B','B-201','triple',2,'2025-26',TO_DATE('2025-07-22','YYYY-MM-DD'),NULL,2800,'active',SYSTIMESTAMP);
INSERT INTO hostel_allotments VALUES (seq_hostel_id.NEXTVAL,1007,'Boys Hostel B','B-202','triple',2,'2025-26',TO_DATE('2025-07-22','YYYY-MM-DD'),NULL,2800,'active',SYSTIMESTAMP);
INSERT INTO hostel_allotments VALUES (seq_hostel_id.NEXTVAL,1002,'Girls Hostel A','GA-101','single',1,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),NULL,4500,'active',SYSTIMESTAMP);
INSERT INTO hostel_allotments VALUES (seq_hostel_id.NEXTVAL,1004,'Girls Hostel A','GA-102','double',1,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),NULL,3500,'active',SYSTIMESTAMP);
INSERT INTO hostel_allotments VALUES (seq_hostel_id.NEXTVAL,1006,'Girls Hostel B','GB-201','double',2,'2025-26',TO_DATE('2025-07-22','YYYY-MM-DD'),NULL,3500,'active',SYSTIMESTAMP);
INSERT INTO hostel_allotments VALUES (seq_hostel_id.NEXTVAL,1008,'Girls Hostel A','GA-103','single',1,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),NULL,4500,'active',SYSTIMESTAMP);
INSERT INTO hostel_allotments VALUES (seq_hostel_id.NEXTVAL,1012,'Boys Hostel A','A-103','double',1,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),NULL,3500,'active',SYSTIMESTAMP);
INSERT INTO hostel_allotments VALUES (seq_hostel_id.NEXTVAL,1013,'Boys Hostel C','C-301','triple',3,'2025-26',TO_DATE('2025-07-22','YYYY-MM-DD'),NULL,2800,'active',SYSTIMESTAMP);
INSERT INTO hostel_allotments VALUES (seq_hostel_id.NEXTVAL,1015,'Girls Hostel B','GB-202','double',2,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),NULL,3500,'active',SYSTIMESTAMP);
INSERT INTO hostel_allotments VALUES (seq_hostel_id.NEXTVAL,1016,'Boys Hostel A','A-104','double',1,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),NULL,3500,'active',SYSTIMESTAMP);
INSERT INTO hostel_allotments VALUES (seq_hostel_id.NEXTVAL,1029,'Boys Hostel B','B-203','triple',2,'2025-26',TO_DATE('2025-07-22','YYYY-MM-DD'),NULL,2800,'active',SYSTIMESTAMP);
INSERT INTO hostel_allotments VALUES (seq_hostel_id.NEXTVAL,1033,'Boys Hostel C','C-302','double',3,'2025-26',TO_DATE('2025-07-22','YYYY-MM-DD'),NULL,3500,'active',SYSTIMESTAMP);
COMMIT;

-- ============================================================
-- LIBRARY TRANSACTIONS
-- ============================================================
INSERT INTO library_transactions VALUES (seq_lib_id.NEXTVAL,1001,'Introduction to Algorithms','978-0262033848','Cormen et al.',TO_DATE('2025-01-10','YYYY-MM-DD'),TO_DATE('2025-01-24','YYYY-MM-DD'),TO_DATE('2025-01-22','YYYY-MM-DD'),0,'returned',SYSTIMESTAMP);
INSERT INTO library_transactions VALUES (seq_lib_id.NEXTVAL,1001,'Database System Concepts','978-0073523323','Silberschatz',TO_DATE('2025-02-05','YYYY-MM-DD'),TO_DATE('2025-02-19','YYYY-MM-DD'),NULL,0,'issued',SYSTIMESTAMP);
INSERT INTO library_transactions VALUES (seq_lib_id.NEXTVAL,1002,'Clean Code','978-0132350884','Robert Martin',TO_DATE('2025-01-15','YYYY-MM-DD'),TO_DATE('2025-01-29','YYYY-MM-DD'),TO_DATE('2025-01-28','YYYY-MM-DD'),0,'returned',SYSTIMESTAMP);
INSERT INTO library_transactions VALUES (seq_lib_id.NEXTVAL,1003,'Operating System Concepts','978-1118063330','Silberschatz',TO_DATE('2025-01-20','YYYY-MM-DD'),TO_DATE('2025-02-03','YYYY-MM-DD'),NULL,50,'overdue',SYSTIMESTAMP);
INSERT INTO library_transactions VALUES (seq_lib_id.NEXTVAL,1005,'Computer Networks','978-0132126953','Tanenbaum',TO_DATE('2025-02-01','YYYY-MM-DD'),TO_DATE('2025-02-15','YYYY-MM-DD'),TO_DATE('2025-02-14','YYYY-MM-DD'),0,'returned',SYSTIMESTAMP);
INSERT INTO library_transactions VALUES (seq_lib_id.NEXTVAL,1007,'Web Technologies','978-0071333405','Uttam Roy',TO_DATE('2025-01-25','YYYY-MM-DD'),TO_DATE('2025-02-08','YYYY-MM-DD'),NULL,100,'overdue',SYSTIMESTAMP);
INSERT INTO library_transactions VALUES (seq_lib_id.NEXTVAL,1008,'Digital Signal Processing','978-0131873742','Proakis',TO_DATE('2025-02-10','YYYY-MM-DD'),TO_DATE('2025-02-24','YYYY-MM-DD'),TO_DATE('2025-02-23','YYYY-MM-DD'),0,'returned',SYSTIMESTAMP);
INSERT INTO library_transactions VALUES (seq_lib_id.NEXTVAL,1012,'Python Programming','978-0134444321','Deitel',TO_DATE('2025-01-12','YYYY-MM-DD'),TO_DATE('2025-01-26','YYYY-MM-DD'),TO_DATE('2025-01-30','YYYY-MM-DD'),20,'returned',SYSTIMESTAMP);
INSERT INTO library_transactions VALUES (seq_lib_id.NEXTVAL,1015,'Artificial Intelligence','978-0136042594','Russell & Norvig',TO_DATE('2025-02-15','YYYY-MM-DD'),TO_DATE('2025-03-01','YYYY-MM-DD'),NULL,0,'issued',SYSTIMESTAMP);
INSERT INTO library_transactions VALUES (seq_lib_id.NEXTVAL,1016,'Machine Learning','978-1491962299','Aurélien Géron',TO_DATE('2025-02-20','YYYY-MM-DD'),TO_DATE('2025-03-06','YYYY-MM-DD'),NULL,0,'issued',SYSTIMESTAMP);
INSERT INTO library_transactions VALUES (seq_lib_id.NEXTVAL,1029,'Data Structures','978-0131911703','Weiss',TO_DATE('2025-01-18','YYYY-MM-DD'),TO_DATE('2025-02-01','YYYY-MM-DD'),TO_DATE('2025-02-01','YYYY-MM-DD'),0,'returned',SYSTIMESTAMP);
INSERT INTO library_transactions VALUES (seq_lib_id.NEXTVAL,1033,'Software Engineering','978-0137035151','Pressman',TO_DATE('2025-02-08','YYYY-MM-DD'),TO_DATE('2025-02-22','YYYY-MM-DD'),NULL,30,'overdue',SYSTIMESTAMP);
INSERT INTO library_transactions VALUES (seq_lib_id.NEXTVAL,1013,'Thermodynamics','978-0073398174','Cengel',TO_DATE('2025-01-22','YYYY-MM-DD'),TO_DATE('2025-02-05','YYYY-MM-DD'),TO_DATE('2025-02-04','YYYY-MM-DD'),0,'returned',SYSTIMESTAMP);
INSERT INTO library_transactions VALUES (seq_lib_id.NEXTVAL,1017,'Cloud Computing','978-0071845373','Buyya',TO_DATE('2025-02-12','YYYY-MM-DD'),TO_DATE('2025-02-26','YYYY-MM-DD'),NULL,0,'issued',SYSTIMESTAMP);
INSERT INTO library_transactions VALUES (seq_lib_id.NEXTVAL,1021,'DBMS Concepts','978-0073523323','Silberschatz',TO_DATE('2025-03-01','YYYY-MM-DD'),TO_DATE('2025-03-15','YYYY-MM-DD'),NULL,0,'issued',SYSTIMESTAMP);
COMMIT;

-- ============================================================
-- PLACEMENTS
-- ============================================================
INSERT INTO placements VALUES (seq_placement_id.NEXTVAL,1015,'Google India','Software Engineer',18.5,'campus',TO_DATE('2025-11-20','YYYY-MM-DD'),'accepted','Bangalore',SYSTIMESTAMP);
INSERT INTO placements VALUES (seq_placement_id.NEXTVAL,1016,'Microsoft','SDE-1',16.0,'campus',TO_DATE('2025-11-21','YYYY-MM-DD'),'accepted','Hyderabad',SYSTIMESTAMP);
INSERT INTO placements VALUES (seq_placement_id.NEXTVAL,1017,'Infosys','Systems Engineer',4.5,'campus',TO_DATE('2025-11-22','YYYY-MM-DD'),'accepted','Pune',SYSTIMESTAMP);
INSERT INTO placements VALUES (seq_placement_id.NEXTVAL,1020,'Amazon','SDE-1',14.0,'campus',TO_DATE('2025-11-20','YYYY-MM-DD'),'accepted','Bangalore',SYSTIMESTAMP);
INSERT INTO placements VALUES (seq_placement_id.NEXTVAL,1023,'TCS','IT Analyst',7.0,'campus',TO_DATE('2025-11-22','YYYY-MM-DD'),'accepted','Chennai',SYSTIMESTAMP);
INSERT INTO placements VALUES (seq_placement_id.NEXTVAL,1025,'L&T','Graduate Engineer Trainee',6.5,'campus',TO_DATE('2025-11-23','YYYY-MM-DD'),'accepted','Mumbai',SYSTIMESTAMP);
INSERT INTO placements VALUES (seq_placement_id.NEXTVAL,1027,'Qualcomm','VLSI Engineer',12.0,'campus',TO_DATE('2025-11-21','YYYY-MM-DD'),'accepted','Hyderabad',SYSTIMESTAMP);
INSERT INTO placements VALUES (seq_placement_id.NEXTVAL,1033,'Wipro','Project Engineer',5.5,'campus',TO_DATE('2025-11-22','YYYY-MM-DD'),'accepted','Bangalore',SYSTIMESTAMP);
INSERT INTO placements VALUES (seq_placement_id.NEXTVAL,1034,'HCL','Software Developer',5.0,'campus',TO_DATE('2025-11-22','YYYY-MM-DD'),'accepted','Noida',SYSTIMESTAMP);
INSERT INTO placements VALUES (seq_placement_id.NEXTVAL,1029,'Cognizant','Programmer Analyst',4.5,'campus',TO_DATE('2025-11-23','YYYY-MM-DD'),'accepted','Chennai',SYSTIMESTAMP);
-- Internships
INSERT INTO placements VALUES (seq_placement_id.NEXTVAL,1001,'Flipkart','SDE Intern',0.8,'internship',TO_DATE('2025-05-15','YYYY-MM-DD'),'accepted','Bangalore',SYSTIMESTAMP);
INSERT INTO placements VALUES (seq_placement_id.NEXTVAL,1002,'Zomato','Backend Intern',0.6,'internship',TO_DATE('2025-05-15','YYYY-MM-DD'),'accepted','Gurgaon',SYSTIMESTAMP);
INSERT INTO placements VALUES (seq_placement_id.NEXTVAL,1005,'Razorpay','Full Stack Intern',0.7,'internship',TO_DATE('2025-05-20','YYYY-MM-DD'),'accepted','Bangalore',SYSTIMESTAMP);
INSERT INTO placements VALUES (seq_placement_id.NEXTVAL,1012,'Swiggy','Data Analyst Intern',0.5,'internship',TO_DATE('2025-05-20','YYYY-MM-DD'),'accepted','Bangalore',SYSTIMESTAMP);
INSERT INTO placements VALUES (seq_placement_id.NEXTVAL,1015,'DeepMind','AI Research Intern',1.5,'internship',TO_DATE('2025-05-10','YYYY-MM-DD'),'accepted','London (Remote)',SYSTIMESTAMP);
COMMIT;

-- ============================================================
-- GRIEVANCES
-- ============================================================
INSERT INTO grievances VALUES (seq_grievance_id.NEXTVAL,1003,'academic','Result not updated for CS303','My CS303 final exam result has not been updated in the portal even after 2 weeks.',TO_DATE('2025-12-05','YYYY-MM-DD'),201,'Result was pending due to re-evaluation. Updated now.',TO_DATE('2025-12-10','YYYY-MM-DD'),'resolved','high',SYSTIMESTAMP);
INSERT INTO grievances VALUES (seq_grievance_id.NEXTVAL,1007,'fees','Duplicate fee deduction','Tuition fee was deducted twice from my account for the same semester.',TO_DATE('2025-08-10','YYYY-MM-DD'),201,'Verified with accounts. Refund processed.',TO_DATE('2025-08-20','YYYY-MM-DD'),'resolved','high',SYSTIMESTAMP);
INSERT INTO grievances VALUES (seq_grievance_id.NEXTVAL,1013,'hostel','Water supply issue in Boys Hostel C','No water supply in Block C from 6 AM to 10 AM daily for past 2 weeks.',TO_DATE('2025-09-15','YYYY-MM-DD'),205,'Plumbing issue identified and fixed. New pump installed.',TO_DATE('2025-09-22','YYYY-MM-DD'),'resolved','medium',SYSTIMESTAMP);
INSERT INTO grievances VALUES (seq_grievance_id.NEXTVAL,1016,'faculty','Faculty not covering syllabus','CS401 faculty has covered only 40% of syllabus with 2 months left for exams.',TO_DATE('2025-10-01','YYYY-MM-DD'),201,NULL,NULL,'in_progress','high',SYSTIMESTAMP);
INSERT INTO grievances VALUES (seq_grievance_id.NEXTVAL,1021,'infrastructure','Projector not working in Room 201','The projector in Room 201 has been non-functional for 3 weeks.',TO_DATE('2025-10-10','YYYY-MM-DD'),202,'Projector replaced with new unit.',TO_DATE('2025-10-15','YYYY-MM-DD'),'resolved','low',SYSTIMESTAMP);
INSERT INTO grievances VALUES (seq_grievance_id.NEXTVAL,1029,'academic','Bridge course material not provided','As a lateral entry student, promised bridge course material was not provided.',TO_DATE('2025-08-05','YYYY-MM-DD'),201,'Material provided. Extra classes scheduled.',TO_DATE('2025-08-12','YYYY-MM-DD'),'resolved','medium',SYSTIMESTAMP);
INSERT INTO grievances VALUES (seq_grievance_id.NEXTVAL,1033,'academic','Credit transfer not processed','Credits from previous college not transferred as promised during admission.',TO_DATE('2025-08-20','YYYY-MM-DD'),201,NULL,NULL,'in_progress','high',SYSTIMESTAMP);
INSERT INTO grievances VALUES (seq_grievance_id.NEXTVAL,1005,'fees','Scholarship amount not credited','Merit scholarship for 2025-26 not credited to account despite approval letter.',TO_DATE('2025-09-01','YYYY-MM-DD'),203,'Accounts dept notified. Amount credited.',TO_DATE('2025-09-10','YYYY-MM-DD'),'resolved','medium',SYSTIMESTAMP);
INSERT INTO grievances VALUES (seq_grievance_id.NEXTVAL,1002,'hostel','Ragging complaint','Facing ragging from senior students in hostel.',TO_DATE('2025-08-25','YYYY-MM-DD'),201,'Anti-ragging committee investigated. Seniors warned.',TO_DATE('2025-08-28','YYYY-MM-DD'),'resolved','high',SYSTIMESTAMP);
INSERT INTO grievances VALUES (seq_grievance_id.NEXTVAL,1004,'academic','Attendance marked wrong','Attendance marked absent on 5 dates when I was present.',TO_DATE('2025-11-01','YYYY-MM-DD'),202,NULL,NULL,'open','medium',SYSTIMESTAMP);
COMMIT;

-- ============================================================
-- NOTIFICATIONS
-- ============================================================
INSERT INTO notifications VALUES (seq_notif_id.NEXTVAL,'Semester Exam Schedule Released','Final semester examinations will commence from November 15, 2025. Hall tickets available from November 1.','all',NULL,201,1,SYSTIMESTAMP);
INSERT INTO notifications VALUES (seq_notif_id.NEXTVAL,'Fee Payment Deadline','Last date for tuition fee payment is July 31, 2025. Late fee of Rs.500/day will be charged after due date.','student',NULL,201,1,SYSTIMESTAMP);
INSERT INTO notifications VALUES (seq_notif_id.NEXTVAL,'Campus Placement Drive - Google','Google India will conduct campus placement drive on November 20. Eligible: CS/IT 6th sem with CGPA >= 7.5.','student',1,201,1,SYSTIMESTAMP);
INSERT INTO notifications VALUES (seq_notif_id.NEXTVAL,'Faculty Development Program','All faculty members are required to attend the FDP on AI in Education on March 15-16, 2025.','faculty',NULL,201,1,SYSTIMESTAMP);
INSERT INTO notifications VALUES (seq_notif_id.NEXTVAL,'Annual Technical Fest - TechVista 2025','Annual technical festival TechVista 2025 scheduled for February 20-22. Register before February 10.','all',NULL,201,1,SYSTIMESTAMP);
INSERT INTO notifications VALUES (seq_notif_id.NEXTVAL,'Scholarship Applications Open','Applications for merit and need-based scholarships for 2025-26 are now open. Last date: September 30.','student',NULL,201,1,SYSTIMESTAMP);
INSERT INTO notifications VALUES (seq_notif_id.NEXTVAL,'Library Book Return Reminder','All borrowed books must be returned before November 10 for semester end clearance.','student',NULL,201,1,SYSTIMESTAMP);
INSERT INTO notifications VALUES (seq_notif_id.NEXTVAL,'Anti-Ragging Policy','Zero tolerance for ragging. Report incidents to anti-ragging committee or helpline 1800-180-5522.','all',NULL,201,1,SYSTIMESTAMP);
INSERT INTO notifications VALUES (seq_notif_id.NEXTVAL,'Result Declaration - Sem 4','Semester 4 results have been declared. Students can view results in the portal.','student',NULL,201,1,SYSTIMESTAMP);
INSERT INTO notifications VALUES (seq_notif_id.NEXTVAL,'Lateral Entry Orientation','Orientation program for lateral entry students on August 5, 2025 at Main Auditorium, 10 AM.','student',NULL,201,1,SYSTIMESTAMP);
COMMIT;

-- ============================================================
-- EVENTS
-- ============================================================
INSERT INTO events VALUES (seq_event_id.NEXTVAL,'TechVista 2025','technical','Annual technical festival with hackathon, paper presentation, coding contest and robotics.',TO_DATE('2025-02-20','YYYY-MM-DD'),'Main Auditorium & Labs','Student Council',NULL,500,1,SYSTIMESTAMP);
INSERT INTO events VALUES (seq_event_id.NEXTVAL,'Culturals - Utsav 2025','cultural','Annual cultural fest with dance, music, drama and art competitions.',TO_DATE('2025-03-10','YYYY-MM-DD'),'Open Air Theatre','Cultural Committee',NULL,800,1,SYSTIMESTAMP);
INSERT INTO events VALUES (seq_event_id.NEXTVAL,'AI/ML Workshop','workshop','2-day hands-on workshop on Machine Learning using Python and TensorFlow.',TO_DATE('2025-02-15','YYYY-MM-DD'),'CS Lab 1','CS Department',1,60,1,SYSTIMESTAMP);
INSERT INTO events VALUES (seq_event_id.NEXTVAL,'Industry Expert Talk - Cloud Computing','seminar','Talk by AWS Solutions Architect on Cloud Computing trends and career opportunities.',TO_DATE('2025-03-05','YYYY-MM-DD'),'Seminar Hall','IT Department',2,150,1,SYSTIMESTAMP);
INSERT INTO events VALUES (seq_event_id.NEXTVAL,'Sports Day 2025','sports','Annual sports day with cricket, football, athletics and indoor games.',TO_DATE('2025-01-25','YYYY-MM-DD'),'Sports Ground','Sports Committee',NULL,400,0,SYSTIMESTAMP);
INSERT INTO events VALUES (seq_event_id.NEXTVAL,'GATE Preparation Seminar','seminar','Guidance session for GATE 2026 aspirants by alumni who cleared GATE with top ranks.',TO_DATE('2025-04-10','YYYY-MM-DD'),'Seminar Hall','Training & Placement Cell',NULL,200,1,SYSTIMESTAMP);
INSERT INTO events VALUES (seq_event_id.NEXTVAL,'Hackathon - Code4Change','technical','24-hour hackathon focused on social impact solutions using technology.',TO_DATE('2025-02-22','YYYY-MM-DD'),'Innovation Lab','CS & IT Departments',NULL,120,1,SYSTIMESTAMP);
INSERT INTO events VALUES (seq_event_id.NEXTVAL,'Robotics Competition','technical','Inter-college robotics competition with line follower and obstacle avoidance challenges.',TO_DATE('2025-02-21','YYYY-MM-DD'),'Mechanical Lab','ME & EC Departments',NULL,80,1,SYSTIMESTAMP);
COMMIT;

-- ============================================================
-- EVENT REGISTRATIONS
-- ============================================================
INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,1,1001,SYSTIMESTAMP,'registered');
INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,1,1002,SYSTIMESTAMP,'registered');
INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,1,1005,SYSTIMESTAMP,'registered');
INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,1,1012,SYSTIMESTAMP,'registered');
INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,1,1015,SYSTIMESTAMP,'registered');
INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,1,1016,SYSTIMESTAMP,'registered');
INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,3,1001,SYSTIMESTAMP,'registered');
INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,3,1002,SYSTIMESTAMP,'registered');
INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,3,1015,SYSTIMESTAMP,'registered');
INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,3,1016,SYSTIMESTAMP,'registered');
INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,4,1005,SYSTIMESTAMP,'registered');
INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,4,1017,SYSTIMESTAMP,'registered');
INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,7,1001,SYSTIMESTAMP,'registered');
INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,7,1002,SYSTIMESTAMP,'registered');
INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,7,1005,SYSTIMESTAMP,'registered');
INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,2,1002,SYSTIMESTAMP,'registered');
INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,2,1004,SYSTIMESTAMP,'registered');
INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,2,1006,SYSTIMESTAMP,'registered');
INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,6,1015,SYSTIMESTAMP,'registered');
INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,6,1016,SYSTIMESTAMP,'registered');
INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,6,1020,SYSTIMESTAMP,'registered');
COMMIT;

-- ============================================================
-- SCHOLARSHIPS
-- ============================================================
INSERT INTO scholarships VALUES (seq_scholarship_id.NEXTVAL,1002,'Merit Scholarship',25000,'2025-26',TO_DATE('2025-09-15','YYYY-MM-DD'),'awarded',SYSTIMESTAMP);
INSERT INTO scholarships VALUES (seq_scholarship_id.NEXTVAL,1015,'Merit Scholarship',25000,'2025-26',TO_DATE('2025-09-15','YYYY-MM-DD'),'awarded',SYSTIMESTAMP);
INSERT INTO scholarships VALUES (seq_scholarship_id.NEXTVAL,1005,'SC/ST Scholarship',50000,'2025-26',TO_DATE('2025-09-20','YYYY-MM-DD'),'awarded',SYSTIMESTAMP);
INSERT INTO scholarships VALUES (seq_scholarship_id.NEXTVAL,1021,'Need-Based Scholarship',15000,'2025-26',TO_DATE('2025-10-01','YYYY-MM-DD'),'awarded',SYSTIMESTAMP);
INSERT INTO scholarships VALUES (seq_scholarship_id.NEXTVAL,1029,'Lateral Entry Scholarship',10000,'2025-26',TO_DATE('2025-09-25','YYYY-MM-DD'),'awarded',SYSTIMESTAMP);
INSERT INTO scholarships VALUES (seq_scholarship_id.NEXTVAL,1030,'Lateral Entry Scholarship',10000,'2025-26',TO_DATE('2025-09-25','YYYY-MM-DD'),'awarded',SYSTIMESTAMP);
INSERT INTO scholarships VALUES (seq_scholarship_id.NEXTVAL,1016,'Sports Scholarship',8000,'2025-26',TO_DATE('2025-10-05','YYYY-MM-DD'),'awarded',SYSTIMESTAMP);
INSERT INTO scholarships VALUES (seq_scholarship_id.NEXTVAL,1008,'Girls Empowerment Scholarship',20000,'2025-26',TO_DATE('2025-09-18','YYYY-MM-DD'),'awarded',SYSTIMESTAMP);
COMMIT;

-- ============================================================
-- FINAL VERIFICATION
-- ============================================================
SELECT 'Students          : '||COUNT(*) FROM students;
SELECT 'Transfers         : '||COUNT(*) FROM student_transfers;
SELECT 'Counselling       : '||COUNT(*) FROM counselling_sessions;
SELECT 'Hostel            : '||COUNT(*) FROM hostel_allotments;
SELECT 'Library           : '||COUNT(*) FROM library_transactions;
SELECT 'Placements        : '||COUNT(*) FROM placements;
SELECT 'Grievances        : '||COUNT(*) FROM grievances;
SELECT 'Notifications     : '||COUNT(*) FROM notifications;
SELECT 'Events            : '||COUNT(*) FROM events;
SELECT 'Event Registrations: '||COUNT(*) FROM event_registrations;
SELECT 'Scholarships      : '||COUNT(*) FROM scholarships;
