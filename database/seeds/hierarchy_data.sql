SET DEFINE OFF
-- ============================================================
-- COLLEGE ADMINISTRATION
-- ============================================================
INSERT INTO college_admin VALUES (seq_admin_id.NEXTVAL,'Dr. K. Ramasamy','Principal','Ph.D. Computer Science, IIT Madras',28,'principal@university.edu','9444001001',TO_DATE('2018-06-01','YYYY-MM-DD'),1,SYSTIMESTAMP);
INSERT INTO college_admin VALUES (seq_admin_id.NEXTVAL,'Dr. S. Meenakshi','Vice Principal','Ph.D. Electronics, Anna University',22,'vp@university.edu','9444001002',TO_DATE('2019-07-01','YYYY-MM-DD'),1,SYSTIMESTAMP);
INSERT INTO college_admin VALUES (seq_admin_id.NEXTVAL,'Dr. P. Venkataraman','Dean of Academics','Ph.D. Mathematics, IIT Bombay',25,'dean.academics@university.edu','9444001003',TO_DATE('2020-01-01','YYYY-MM-DD'),1,SYSTIMESTAMP);
INSERT INTO college_admin VALUES (seq_admin_id.NEXTVAL,'Mr. R. Krishnamurthy','Registrar','M.E. Civil Engineering',18,'registrar@university.edu','9444001004',TO_DATE('2015-03-01','YYYY-MM-DD'),1,SYSTIMESTAMP);
INSERT INTO college_admin VALUES (seq_admin_id.NEXTVAL,'Dr. A. Sundaram','Dean of Student Affairs','Ph.D. Management',20,'dean.students@university.edu','9444001005',TO_DATE('2021-06-01','YYYY-MM-DD'),1,SYSTIMESTAMP);
INSERT INTO college_admin VALUES (seq_admin_id.NEXTVAL,'Mr. T. Balasubramanian','Controller of Examinations','M.Sc. Mathematics',15,'coe@university.edu','9444001006',TO_DATE('2016-08-01','YYYY-MM-DD'),1,SYSTIMESTAMP);
COMMIT;

-- ============================================================
-- FACULTY ROLES (multiple roles per faculty)
-- ============================================================
-- CS Dept
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,201,'hod',1,NULL,'2025-26','Head of Department - Computer Science',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,201,'placement_coord',1,NULL,'2025-26','Placement Coordinator - CS Dept',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,201,'class_incharge',1,'4th Year','2025-26','Class Incharge - CS 4th Year',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,202,'class_incharge',1,'2nd Year','2025-26','Class Incharge - CS 2nd Year',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,202,'gate_coord',1,NULL,'2025-26','GATE and Higher Studies Coordinator',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,202,'exam_cell',1,NULL,'2025-26','Exam Cell Incharge - CS Dept',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,201,'tutor',1,'4th Year Batch A','2025-26','Tutor for CS 4th Year Batch A (1001,1002,1003)',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,202,'tutor',1,'4th Year Batch B','2025-26','Tutor for CS 4th Year Batch B (1012,1015,1016)',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,201,'research_coord',1,NULL,'2025-26','Research and Publications Coordinator',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,202,'anti_ragging',1,NULL,'2025-26','Anti-Ragging Committee Member',1,SYSTIMESTAMP);
-- IT Dept
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,203,'hod',2,NULL,'2025-26','Head of Department - Information Technology',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,203,'class_incharge',2,'4th Year','2025-26','Class Incharge - IT 4th Year',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,203,'tutor',2,'4th Year Batch A','2025-26','Tutor for IT 4th Year Batch A (1005,1007)',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,204,'class_incharge',2,'2nd Year','2025-26','Class Incharge - IT 2nd Year',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,204,'placement_coord',2,NULL,'2025-26','Placement Coordinator - IT Dept',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,204,'tutor',2,'2nd Year Batch A','2025-26','Tutor for IT 2nd Year Batch A (1006)',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,203,'industry_liaison',2,NULL,'2025-26','Industry Liaison and MOU Coordinator',1,SYSTIMESTAMP);
-- ME Dept
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,205,'hod',3,NULL,'2025-26','Head of Department - Mechanical Engineering',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,205,'class_incharge',3,'4th Year','2025-26','Class Incharge - ME 4th Year',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,205,'tutor',3,'4th Year Batch A','2025-26','Tutor for ME 4th Year Batch A (1013)',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,206,'lab_incharge',3,NULL,'2025-26','Mechanical Lab Incharge',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,206,'sports_coord',3,NULL,'2025-26','Sports Coordinator',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,205,'gate_coord',3,NULL,'2025-26','GATE Coordinator - ME Dept',1,SYSTIMESTAMP);
-- EC Dept
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,207,'hod',4,NULL,'2025-26','Head of Department - Electronics',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,207,'class_incharge',4,'4th Year','2025-26','Class Incharge - EC 4th Year',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,207,'tutor',4,'4th Year Batch A','2025-26','Tutor for EC 4th Year Batch A (1008)',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,208,'lab_incharge',4,NULL,'2025-26','Electronics Lab Incharge',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,208,'cultural_coord',4,NULL,'2025-26','Cultural Activities Coordinator',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,207,'research_coord',4,NULL,'2025-26','Research Coordinator - EC Dept',1,SYSTIMESTAMP);
-- College-level roles
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,201,'iqac_coord',NULL,NULL,'2025-26','IQAC Coordinator - Internal Quality Assurance Cell',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,203,'nss_officer',NULL,NULL,'2025-26','NSS Programme Officer',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,205,'ncc_officer',NULL,NULL,'2025-26','NCC Officer - Army Wing',1,SYSTIMESTAMP);
INSERT INTO faculty_roles VALUES (seq_frole_id.NEXTVAL,204,'admission_incharge',NULL,NULL,'2025-26','Admission Incharge - TNEA Counselling',1,SYSTIMESTAMP);
COMMIT;

-- ============================================================
-- TUTOR ASSIGNMENTS (each tutor handles ~15-20 students)
-- ============================================================
-- Faculty 201 (John Davidson) - CS 4th Year Batch A
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,201,1001,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'Good academic performance. Monitor attendance.',1,SYSTIMESTAMP);
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,201,1002,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'Excellent student. Encourage for higher studies.',1,SYSTIMESTAMP);
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,201,1003,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'At risk - low attendance and arrears. Needs close monitoring.',1,SYSTIMESTAMP);
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,201,1021,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'Financial difficulties. Helped with scholarship application.',1,SYSTIMESTAMP);
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,201,1022,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),NULL,1,SYSTIMESTAMP);
-- Faculty 202 (Sarah Williams) - CS 4th Year Batch B + 2nd Year
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,202,1012,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'Good student. Active in E-Cell.',1,SYSTIMESTAMP);
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,202,1015,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'Top performer. IEEE chairperson. Applying for MS abroad.',1,SYSTIMESTAMP);
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,202,1016,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'Sports quota student. Cricket team captain. Monitor academics.',1,SYSTIMESTAMP);
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,202,1004,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'2nd year student. Active in NSS and Culturals.',1,SYSTIMESTAMP);
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,202,1020,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'NRI student. Good performance.',1,SYSTIMESTAMP);
-- Faculty 203 (Michael Brown) - IT 4th Year
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,203,1005,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'Has one arrear. Cleared in supplementary. Monitor.',1,SYSTIMESTAMP);
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,203,1007,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'At risk - 2 active arrears. Low attendance. Parents informed.',1,SYSTIMESTAMP);
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,203,1017,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'IT 6th year. Placed at Infosys. Good student.',1,SYSTIMESTAMP);
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,203,1029,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'Lateral entry student. Needs extra support for theory subjects.',1,SYSTIMESTAMP);
-- Faculty 204 (Anita Desai) - IT 2nd Year
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,204,1006,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'Good 2nd year student.',1,SYSTIMESTAMP);
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,204,1023,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'IT 6th year. Placed at TCS.',1,SYSTIMESTAMP);
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,204,1024,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),NULL,1,SYSTIMESTAMP);
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,204,1030,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'Lateral entry IT student.',1,SYSTIMESTAMP);
-- Faculty 205 (Rajesh Nair) - ME 4th Year
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,205,1013,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'RoboTech club president. Good practical skills.',1,SYSTIMESTAMP);
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,205,1025,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'ME 6th year. Placed at L&T.',1,SYSTIMESTAMP);
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,205,1026,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),NULL,1,SYSTIMESTAMP);
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,205,1031,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'ME lateral entry student.',1,SYSTIMESTAMP);
-- Faculty 207 (Deepak Verma) - EC 4th Year
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,207,1008,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'Good EC student. IEEE member.',1,SYSTIMESTAMP);
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,207,1027,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'EC 6th year. Placed at Qualcomm.',1,SYSTIMESTAMP);
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,207,1028,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),NULL,1,SYSTIMESTAMP);
INSERT INTO tutor_assignments VALUES (seq_tutor_id.NEXTVAL,207,1032,'2025-26',TO_DATE('2025-07-20','YYYY-MM-DD'),'EC lateral entry student.',1,SYSTIMESTAMP);
COMMIT;

-- ============================================================
-- STUDENT ACHIEVEMENTS
-- ============================================================
INSERT INTO student_achievements VALUES (seq_sachieve_id.NEXTVAL,1015,'technical','1st Place - Google Kickstart Round C 2025','Secured 1st place among 500+ participants in Google Kickstart competitive programming contest.',TO_DATE('2025-03-15','YYYY-MM-DD'),'international','1st Place',50000,'GKS2025-001',201,SYSTIMESTAMP);
INSERT INTO student_achievements VALUES (seq_sachieve_id.NEXTVAL,1015,'research','Published Paper - IEEE ICACCS 2025','Published research paper on CNN-based plant disease detection in IEEE International Conference on Advances in Computing and Communication Systems.',TO_DATE('2025-02-20','YYYY-MM-DD'),'international','Published',NULL,'IEEE-2025-CS-047',201,SYSTIMESTAMP);
INSERT INTO student_achievements VALUES (seq_sachieve_id.NEXTVAL,1002,'technical','1st Place - CodeChef Hackathon 2025','Won 1st place in CodeChef National Hackathon with AI-based traffic management solution.',TO_DATE('2025-01-25','YYYY-MM-DD'),'national','1st Place',25000,'CCH2025-CS002',201,SYSTIMESTAMP);
INSERT INTO student_achievements VALUES (seq_sachieve_id.NEXTVAL,1002,'cultural','Classical Dance - State Level','Won 1st place in Bharatanatyam at Tamil Nadu State Level Youth Festival.',TO_DATE('2025-02-10','YYYY-MM-DD'),'state','1st Place',10000,'TNYF2025-D01',204,SYSTIMESTAMP);
INSERT INTO student_achievements VALUES (seq_sachieve_id.NEXTVAL,1016,'sports','College Cricket Team Captain','Led college cricket team to win inter-college cricket tournament 2025.',TO_DATE('2025-01-20','YYYY-MM-DD'),'college','1st Place',5000,'SPORTS2025-CR01',206,SYSTIMESTAMP);
INSERT INTO student_achievements VALUES (seq_sachieve_id.NEXTVAL,1013,'technical','2nd Place - IIT Madras Shaastra Robotics','Secured 2nd place in Robotics competition at IIT Madras Shaastra 2025.',TO_DATE('2025-01-10','YYYY-MM-DD'),'national','2nd Place',15000,'SHAASTRA2025-R02',205,SYSTIMESTAMP);
INSERT INTO student_achievements VALUES (seq_sachieve_id.NEXTVAL,1027,'technical','VLSI Design Award - VLSI Society of India','Best student project award for VLSI-based signal processor design.',TO_DATE('2025-03-05','YYYY-MM-DD'),'national','Best Project',20000,'VSI2025-EC027',207,SYSTIMESTAMP);
INSERT INTO student_achievements VALUES (seq_sachieve_id.NEXTVAL,1033,'technical','Smart India Hackathon 2025 Winner','Won Smart India Hackathon 2025 in Software category with AI-based crop yield prediction.',TO_DATE('2025-08-15','YYYY-MM-DD'),'national','1st Place',100000,'SIH2025-SW033',201,SYSTIMESTAMP);
INSERT INTO student_achievements VALUES (seq_sachieve_id.NEXTVAL,1020,'academic','Amazon SDE-1 Highest Package','Secured highest package of 14 LPA in campus placement 2025.',TO_DATE('2025-11-20','YYYY-MM-DD'),'college','1st Place',NULL,'PLACE2025-CS020',201,SYSTIMESTAMP);
INSERT INTO student_achievements VALUES (seq_sachieve_id.NEXTVAL,1015,'placement','Google India - 18.5 LPA','Placed at Google India as Software Engineer with highest package in college history.',TO_DATE('2025-11-20','YYYY-MM-DD'),'national','Highest Package',NULL,'PLACE2025-CS015',201,SYSTIMESTAMP);
INSERT INTO student_achievements VALUES (seq_sachieve_id.NEXTVAL,1021,'social','NSS Best Volunteer Award','Awarded Best NSS Volunteer at district level for outstanding community service.',TO_DATE('2025-01-26','YYYY-MM-DD'),'district','Best Volunteer',5000,'NSS2025-DL021',203,SYSTIMESTAMP);
INSERT INTO student_achievements VALUES (seq_sachieve_id.NEXTVAL,1025,'sports','Republic Day Camp - NCC','Selected for Republic Day Camp at New Delhi representing Tamil Nadu NCC.',TO_DATE('2025-01-26','YYYY-MM-DD'),'national','Selected',NULL,'NCC2025-RDC025',205,SYSTIMESTAMP);
INSERT INTO student_achievements VALUES (seq_sachieve_id.NEXTVAL,1001,'technical','TCS CodeVita Season 12 - Top 100','Ranked in Top 100 nationally in TCS CodeVita Season 12 programming contest.',TO_DATE('2025-04-10','YYYY-MM-DD'),'national','Top 100',NULL,'CODVITA2025-001',201,SYSTIMESTAMP);
INSERT INTO student_achievements VALUES (seq_sachieve_id.NEXTVAL,1017,'cultural','1st Place - Inter-College Dance','Won 1st place in classical dance at Anna University Zone inter-college cultural meet.',TO_DATE('2025-02-15','YYYY-MM-DD'),'state','1st Place',8000,'AUCULT2025-D017',204,SYSTIMESTAMP);
INSERT INTO student_achievements VALUES (seq_sachieve_id.NEXTVAL,1008,'technical','Best Paper - National Conference on VLSI','Best paper award at National Conference on VLSI and Embedded Systems.',TO_DATE('2025-03-20','YYYY-MM-DD'),'national','Best Paper',10000,'NCVES2025-EC008',207,SYSTIMESTAMP);
COMMIT;

-- ============================================================
-- FACULTY ACHIEVEMENTS
-- ============================================================
INSERT INTO faculty_achievements VALUES (seq_fachieve_id.NEXTVAL,201,'publication','Deep Learning for Student Performance Prediction in Engineering Education','Research paper on using LSTM networks to predict student academic outcomes.',TO_DATE('2025-02-15','YYYY-MM-DD'),'IEEE Transactions on Learning Technologies',3.250,NULL,NULL,'Sarah Williams, Michael Brown','10.1109/TLT.2025.001','international',SYSTIMESTAMP);
INSERT INTO faculty_achievements VALUES (seq_fachieve_id.NEXTVAL,201,'funded_project','AI-Based Smart Campus Management System','DST-funded project to develop AI-powered university management system.',TO_DATE('2024-04-01','YYYY-MM-DD'),NULL,NULL,2500000,'DST - Department of Science and Technology','Sarah Williams','NULL','national',SYSTIMESTAMP);
INSERT INTO faculty_achievements VALUES (seq_fachieve_id.NEXTVAL,202,'publication','Automated Code Review Using NLP Techniques','Paper on using NLP for automated code quality assessment in student submissions.',TO_DATE('2025-01-10','YYYY-MM-DD'),'Springer Journal of Systems and Software',2.100,NULL,NULL,'John Davidson','10.1007/JSS.2025.002','international',SYSTIMESTAMP);
INSERT INTO faculty_achievements VALUES (seq_fachieve_id.NEXTVAL,202,'award','Best Teacher Award - Anna University','Received Best Teacher Award from Anna University for outstanding teaching contributions.',TO_DATE('2025-09-05','YYYY-MM-DD'),'Anna University',NULL,NULL,NULL,NULL,NULL,'state',SYSTIMESTAMP);
INSERT INTO faculty_achievements VALUES (seq_fachieve_id.NEXTVAL,203,'publication','Blockchain-Based Secure Data Sharing in IoT Networks','Research on using blockchain for secure IoT data management.',TO_DATE('2024-11-20','YYYY-MM-DD'),'Elsevier Computer Networks',4.500,NULL,NULL,'Anita Desai','10.1016/CN.2024.003','international',SYSTIMESTAMP);
INSERT INTO faculty_achievements VALUES (seq_fachieve_id.NEXTVAL,203,'funded_project','Smart Agriculture IoT Platform','TNSCST-funded project for IoT-based precision agriculture monitoring.',TO_DATE('2024-06-01','YYYY-MM-DD'),NULL,NULL,800000,'TNSCST - Tamil Nadu State Council for Science and Technology','Anita Desai',NULL,'state',SYSTIMESTAMP);
INSERT INTO faculty_achievements VALUES (seq_fachieve_id.NEXTVAL,205,'publication','Optimization of Additive Manufacturing Parameters Using ML','Paper on using machine learning to optimize 3D printing parameters.',TO_DATE('2025-03-01','YYYY-MM-DD'),'Journal of Manufacturing Processes',5.200,NULL,NULL,'Kavitha Menon','10.1016/JMP.2025.004','international',SYSTIMESTAMP);
INSERT INTO faculty_achievements VALUES (seq_fachieve_id.NEXTVAL,205,'patent','Automated Robotic Arm for Industrial Assembly','Patent granted for novel robotic arm design with adaptive gripping mechanism.',TO_DATE('2024-12-15','YYYY-MM-DD'),'Indian Patent Office',NULL,NULL,NULL,NULL,'202441098765','national',SYSTIMESTAMP);
INSERT INTO faculty_achievements VALUES (seq_fachieve_id.NEXTVAL,207,'publication','VLSI Implementation of FFT for 5G Applications','Research on efficient VLSI architecture for 5G signal processing.',TO_DATE('2025-01-25','YYYY-MM-DD'),'IEEE Transactions on VLSI Systems',3.800,NULL,NULL,'Sunita Rao','10.1109/TVLSI.2025.005','international',SYSTIMESTAMP);
INSERT INTO faculty_achievements VALUES (seq_fachieve_id.NEXTVAL,207,'funded_project','5G Signal Processing Hardware Accelerator','SERB-funded project for developing hardware accelerators for 5G base stations.',TO_DATE('2024-03-01','YYYY-MM-DD'),NULL,NULL,3200000,'SERB - Science and Engineering Research Board','Sunita Rao',NULL,'national',SYSTIMESTAMP);
INSERT INTO faculty_achievements VALUES (seq_fachieve_id.NEXTVAL,204,'publication','Cybersecurity Framework for Cloud-Based Educational Systems','Paper on securing cloud infrastructure in educational institutions.',TO_DATE('2024-10-10','YYYY-MM-DD'),'Computers and Security Journal',4.800,NULL,NULL,'Michael Brown','10.1016/COSE.2024.006','international',SYSTIMESTAMP);
INSERT INTO faculty_achievements VALUES (seq_fachieve_id.NEXTVAL,206,'award','Young Scientist Award - ISTE','Received Young Scientist Award from Indian Society for Technical Education.',TO_DATE('2025-02-28','YYYY-MM-DD'),'ISTE National Convention',NULL,NULL,NULL,NULL,NULL,'national',SYSTIMESTAMP);
COMMIT;

-- ============================================================
-- DEPT ACHIEVEMENTS
-- ============================================================
INSERT INTO dept_achievements VALUES (seq_dachieve_id.NEXTVAL,1,'accreditation','NBA Accreditation Renewed 2025-28','Computer Science department received NBA accreditation renewal for 3 years.',TO_DATE('2025-01-15','YYYY-MM-DD'),'National Board of Accreditation',SYSTIMESTAMP);
INSERT INTO dept_achievements VALUES (seq_dachieve_id.NEXTVAL,1,'placement','100% Placement Record 2024-25','All eligible CS students placed with average package of 8.5 LPA.',TO_DATE('2025-11-30','YYYY-MM-DD'),'Training and Placement Cell',SYSTIMESTAMP);
INSERT INTO dept_achievements VALUES (seq_dachieve_id.NEXTVAL,2,'mou','MOU with Infosys for Campus Connect','Signed MOU with Infosys for Campus Connect program and internship opportunities.',TO_DATE('2025-03-10','YYYY-MM-DD'),'Infosys Limited',SYSTIMESTAMP);
INSERT INTO dept_achievements VALUES (seq_dachieve_id.NEXTVAL,3,'lab_setup','Centre of Excellence in Robotics','Established Centre of Excellence in Robotics with Rs.50 lakh funding from DST.',TO_DATE('2024-12-01','YYYY-MM-DD'),'DST - Department of Science and Technology',SYSTIMESTAMP);
INSERT INTO dept_achievements VALUES (seq_dachieve_id.NEXTVAL,4,'accreditation','NBA Accreditation - EC Department','Electronics department received NBA accreditation for the first time.',TO_DATE('2024-11-20','YYYY-MM-DD'),'National Board of Accreditation',SYSTIMESTAMP);
INSERT INTO dept_achievements VALUES (seq_dachieve_id.NEXTVAL,1,'ranking','Top 50 CS Departments - NIRF 2025','Ranked among Top 50 CS departments in India by NIRF 2025 rankings.',TO_DATE('2025-06-15','YYYY-MM-DD'),'NIRF - National Institutional Ranking Framework',SYSTIMESTAMP);
COMMIT;

-- ============================================================
-- GATE REGISTRATIONS
-- ============================================================
INSERT INTO gate_registrations VALUES (seq_gate_id.NEXTVAL,1015,2026,'CS','GATE2026CS001',NULL,NULL,0,'IIT Madras, IIT Bombay, IISc Bangalore','registered',SYSTIMESTAMP);
INSERT INTO gate_registrations VALUES (seq_gate_id.NEXTVAL,1016,2026,'CS','GATE2026CS002',NULL,NULL,0,'NIT Trichy, NIT Surathkal','registered',SYSTIMESTAMP);
INSERT INTO gate_registrations VALUES (seq_gate_id.NEXTVAL,1020,2026,'CS','GATE2026CS003',NULL,NULL,0,'IIT Hyderabad, BITS Pilani','registered',SYSTIMESTAMP);
INSERT INTO gate_registrations VALUES (seq_gate_id.NEXTVAL,1025,2026,'ME','GATE2026ME001',NULL,NULL,0,'IIT Madras, NIT Trichy','registered',SYSTIMESTAMP);
INSERT INTO gate_registrations VALUES (seq_gate_id.NEXTVAL,1027,2026,'EC','GATE2026EC001',NULL,NULL,0,'IIT Bombay, IIT Delhi','registered',SYSTIMESTAMP);
-- Previous year GATE results
INSERT INTO gate_registrations VALUES (seq_gate_id.NEXTVAL,1033,2025,'CS','GATE2025CS033',68.5,1245,1,'IIT Madras','admitted',SYSTIMESTAMP);
INSERT INTO gate_registrations VALUES (seq_gate_id.NEXTVAL,1034,2025,'CS','GATE2025CS034',52.3,8920,0,NULL,'not_qualified',SYSTIMESTAMP);
COMMIT;

-- ============================================================
-- FACULTY WORKLOAD (subjects assigned)
-- ============================================================
INSERT INTO faculty_workload VALUES (seq_workload_id.NEXTVAL,201,301,'2025-26',4,'A',4,'theory',SYSTIMESTAMP);
INSERT INTO faculty_workload VALUES (seq_workload_id.NEXTVAL,201,303,'2025-26',4,'A',4,'theory',SYSTIMESTAMP);
INSERT INTO faculty_workload VALUES (seq_workload_id.NEXTVAL,201,310,'2025-26',6,'A',4,'theory',SYSTIMESTAMP);
INSERT INTO faculty_workload VALUES (seq_workload_id.NEXTVAL,202,302,'2025-26',2,'A',3,'theory',SYSTIMESTAMP);
INSERT INTO faculty_workload VALUES (seq_workload_id.NEXTVAL,202,312,'2025-26',4,'A',4,'theory',SYSTIMESTAMP);
INSERT INTO faculty_workload VALUES (seq_workload_id.NEXTVAL,202,311,'2025-26',6,'A',4,'theory',SYSTIMESTAMP);
INSERT INTO faculty_workload VALUES (seq_workload_id.NEXTVAL,203,304,'2025-26',4,'A',3,'theory',SYSTIMESTAMP);
INSERT INTO faculty_workload VALUES (seq_workload_id.NEXTVAL,203,313,'2025-26',6,'A',4,'theory',SYSTIMESTAMP);
INSERT INTO faculty_workload VALUES (seq_workload_id.NEXTVAL,204,305,'2025-26',4,'A',4,'theory',SYSTIMESTAMP);
INSERT INTO faculty_workload VALUES (seq_workload_id.NEXTVAL,204,306,'2025-26',2,'A',3,'theory',SYSTIMESTAMP);
INSERT INTO faculty_workload VALUES (seq_workload_id.NEXTVAL,205,307,'2025-26',4,'A',4,'theory',SYSTIMESTAMP);
INSERT INTO faculty_workload VALUES (seq_workload_id.NEXTVAL,205,314,'2025-26',4,'A',4,'theory',SYSTIMESTAMP);
INSERT INTO faculty_workload VALUES (seq_workload_id.NEXTVAL,206,308,'2025-26',4,'A',4,'theory',SYSTIMESTAMP);
INSERT INTO faculty_workload VALUES (seq_workload_id.NEXTVAL,206,315,'2025-26',4,'A',4,'theory',SYSTIMESTAMP);
INSERT INTO faculty_workload VALUES (seq_workload_id.NEXTVAL,207,308,'2025-26',4,'A',4,'theory',SYSTIMESTAMP);
INSERT INTO faculty_workload VALUES (seq_workload_id.NEXTVAL,208,309,'2025-26',4,'A',4,'theory',SYSTIMESTAMP);
COMMIT;

SELECT 'College Admin     : '||COUNT(*) FROM college_admin;
SELECT 'Faculty Roles     : '||COUNT(*) FROM faculty_roles;
SELECT 'Tutor Assignments : '||COUNT(*) FROM tutor_assignments;
SELECT 'Student Achieve   : '||COUNT(*) FROM student_achievements;
SELECT 'Faculty Achieve   : '||COUNT(*) FROM faculty_achievements;
SELECT 'Dept Achieve      : '||COUNT(*) FROM dept_achievements;
SELECT 'GATE Registrations: '||COUNT(*) FROM gate_registrations;
SELECT 'Faculty Workload  : '||COUNT(*) FROM faculty_workload;
