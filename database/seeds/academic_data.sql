-- ============================================================
-- Academic Progress Data
-- ============================================================

-- GRADUATION REQUIREMENTS (B.E. - Anna University R2021)
INSERT INTO graduation_requirements VALUES (seq_req_id.NEXTVAL,1,'R2021',160,96,24,8,24,8,5.0,2,8,SYSTIMESTAMP);
INSERT INTO graduation_requirements VALUES (seq_req_id.NEXTVAL,2,'R2021',160,96,24,8,24,8,5.0,2,8,SYSTIMESTAMP);
INSERT INTO graduation_requirements VALUES (seq_req_id.NEXTVAL,3,'R2021',160,96,24,8,24,8,5.0,2,8,SYSTIMESTAMP);
INSERT INTO graduation_requirements VALUES (seq_req_id.NEXTVAL,4,'R2021',160,96,24,8,24,8,5.0,2,8,SYSTIMESTAMP);
COMMIT;

-- INTERNAL MARKS (CIA1, CIA2, CIA3, Assignment)
-- CS001 Amit - Sem 4
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1001,301,4,'2025-26',42,38,44,9,30.17,201,SYSTIMESTAMP);
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1001,302,4,'2025-26',40,44,41,8,29.5,202,SYSTIMESTAMP);
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1001,303,4,'2025-26',45,43,46,9,31.17,201,SYSTIMESTAMP);
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1001,312,4,'2025-26',41,43,44,8,30.17,202,SYSTIMESTAMP);

-- CS002 Priya - Sem 4
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1002,301,4,'2025-26',48,47,49,10,33.17,201,SYSTIMESTAMP);
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1002,302,4,'2025-26',46,48,47,10,32.17,202,SYSTIMESTAMP);
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1002,303,4,'2025-26',49,48,50,10,33.5,201,SYSTIMESTAMP);
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1002,312,4,'2025-26',47,49,48,10,33.17,202,SYSTIMESTAMP);

-- CS003 Vikram - Sem 4 (struggling)
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1003,301,4,'2025-26',28,32,30,5,21.17,201,SYSTIMESTAMP);
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1003,302,4,'2025-26',22,25,20,4,16.5,202,SYSTIMESTAMP);
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1003,303,4,'2025-26',30,28,32,6,21.5,201,SYSTIMESTAMP);
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1003,312,4,'2025-26',25,22,28,5,18.5,202,SYSTIMESTAMP);

-- CS004 Neha - Sem 2
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1004,302,2,'2025-26',38,40,36,8,27.17,202,SYSTIMESTAMP);

-- IT001 Rahul - Sem 4
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1005,304,4,'2025-26',40,42,38,8,28.5,203,SYSTIMESTAMP);
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1005,305,4,'2025-26',35,38,32,7,25.5,204,SYSTIMESTAMP);

-- IT002 Sneha - Sem 2
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1006,306,2,'2025-26',44,46,43,9,31.17,203,SYSTIMESTAMP);

-- IT003 Arjun - Sem 4 (at risk)
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1007,304,4,'2025-26',24,20,22,4,15.5,203,SYSTIMESTAMP);
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1007,305,4,'2025-26',18,22,20,3,13.5,204,SYSTIMESTAMP);

-- EC001 Divya - Sem 4
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1008,307,4,'2025-26',38,40,42,8,28.5,205,SYSTIMESTAMP);
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1008,308,4,'2025-26',42,44,40,9,30.17,206,SYSTIMESTAMP);

-- ME001 Suraj - Sem 4
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1013,314,4,'2025-26',36,38,34,7,26.17,205,SYSTIMESTAMP);
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1013,315,4,'2025-26',34,36,32,7,25.17,206,SYSTIMESTAMP);

-- CS005 Rohan - Sem 4
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1012,301,4,'2025-26',36,34,38,7,26.17,201,SYSTIMESTAMP);
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1012,302,4,'2025-26',32,35,33,6,24.17,202,SYSTIMESTAMP);
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1012,312,4,'2025-26',38,36,40,8,27.5,202,SYSTIMESTAMP);

-- CS006 Tanvi - Sem 6
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1015,310,6,'2025-26',48,50,47,10,33.5,201,SYSTIMESTAMP);
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1015,311,6,'2025-26',46,48,45,10,32.17,202,SYSTIMESTAMP);

-- CS007 Nikhil - Sem 6
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1016,310,6,'2025-26',38,40,36,8,27.5,201,SYSTIMESTAMP);
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1016,311,6,'2025-26',40,42,38,8,28.5,202,SYSTIMESTAMP);

-- IT004 Meera - Sem 6
INSERT INTO internal_marks VALUES (seq_internal_id.NEXTVAL,1017,313,6,'2025-26',36,38,34,7,26.17,203,SYSTIMESTAMP);

COMMIT;

-- ARREARS (students who failed subjects)
INSERT INTO arrears VALUES (seq_arrear_id.NEXTVAL,1003,302,4,'2025-26',1,0,NULL,NULL,NULL,SYSTIMESTAMP);
INSERT INTO arrears VALUES (seq_arrear_id.NEXTVAL,1007,304,4,'2025-26',1,0,NULL,NULL,NULL,SYSTIMESTAMP);
INSERT INTO arrears VALUES (seq_arrear_id.NEXTVAL,1007,305,4,'2025-26',1,0,NULL,NULL,NULL,SYSTIMESTAMP);
-- Previously cleared arrear
INSERT INTO arrears VALUES (seq_arrear_id.NEXTVAL,1005,305,4,'2025-26',1,1,5,'2025-26',52,SYSTIMESTAMP);
COMMIT;

-- CLUBS
INSERT INTO clubs VALUES (seq_club_id.NEXTVAL,'CodeCraft - Coding Club','technical','Programming contests, hackathons, competitive coding practice and workshops.',201,2018,1,'Every Saturday 3-5 PM',SYSTIMESTAMP);
INSERT INTO clubs VALUES (seq_club_id.NEXTVAL,'RoboTech - Robotics Club','technical','Robotics design, Arduino/Raspberry Pi projects, inter-college competitions.',205,2019,1,'Every Friday 4-6 PM',SYSTIMESTAMP);
INSERT INTO clubs VALUES (seq_club_id.NEXTVAL,'NSS - National Service Scheme','social','Community service, blood donation drives, village adoption, social awareness.',202,2010,1,'Every Sunday 8-10 AM',SYSTIMESTAMP);
INSERT INTO clubs VALUES (seq_club_id.NEXTVAL,'NCC - National Cadet Corps','social','Discipline, leadership, national integration. Army/Navy/Air wing.',205,2008,1,'Tuesday & Thursday 6-7 AM',SYSTIMESTAMP);
INSERT INTO clubs VALUES (seq_club_id.NEXTVAL,'Culturals Club - Kalai Mandram','cultural','Dance, music, drama, fine arts. Organizes college cultural fest Utsav.',204,2012,1,'Wednesday 4-6 PM',SYSTIMESTAMP);
INSERT INTO clubs VALUES (seq_club_id.NEXTVAL,'IEEE Student Branch','professional','IEEE technical talks, paper presentations, workshops on emerging technologies.',201,2015,1,'First Saturday of month',SYSTIMESTAMP);
INSERT INTO clubs VALUES (seq_club_id.NEXTVAL,'Sports Club','sports','Cricket, football, basketball, athletics. Represents college in inter-college meets.',206,2010,1,'Daily 6-7 AM',SYSTIMESTAMP);
INSERT INTO clubs VALUES (seq_club_id.NEXTVAL,'AI/ML Club','technical','Machine learning projects, Kaggle competitions, AI research discussions.',201,2022,1,'Every Thursday 3-5 PM',SYSTIMESTAMP);
INSERT INTO clubs VALUES (seq_club_id.NEXTVAL,'Entrepreneurship Cell - E-Cell','professional','Startup ideas, business plan competitions, industry mentorship.',203,2020,1,'Every Monday 5-6 PM',SYSTIMESTAMP);
INSERT INTO clubs VALUES (seq_club_id.NEXTVAL,'Photography & Media Club','cultural','Photography, videography, college magazine, social media management.',204,2018,1,'Every Sunday 10 AM-12 PM',SYSTIMESTAMP);
COMMIT;

-- CLUB MEMBERSHIPS
-- CodeCraft
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,1,1002,'president',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'Won 1st place in CodeChef Hackathon 2025',SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,1,1001,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'Participated in TCS CodeVita',SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,1,1015,'secretary',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'Organized 3 workshops, won Google Kickstart',SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,1,1016,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,NULL,SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,1,1012,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,NULL,SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,1,1020,'treasurer',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'Managed club budget of Rs.50,000',SYSTIMESTAMP);

-- RoboTech
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,2,1013,'president',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'Led team to 2nd place in IIT Madras Shaastra',SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,2,1008,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,NULL,SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,2,1027,'secretary',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'Designed VLSI-based robot controller',SYSTIMESTAMP);

-- NSS
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,3,1004,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'Participated in 7-day NSS camp',SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,3,1006,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'Blood donation drive organizer',SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,3,1021,'president',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'Organized village adoption program',SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,3,1029,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,NULL,SYSTIMESTAMP);

-- NCC
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,4,1016,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'B Certificate holder',SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,4,1025,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'Attended Republic Day Camp Delhi',SYSTIMESTAMP);

-- Culturals
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,5,1002,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'Classical dance performer',SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,5,1004,'secretary',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'Organized Utsav 2025 cultural fest',SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,5,1017,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'Won 1st in inter-college dance competition',SYSTIMESTAMP);

-- IEEE
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,6,1015,'chairperson',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'Organized 5 technical talks, 2 workshops',SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,6,1005,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,NULL,SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,6,1008,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,NULL,SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,6,1027,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,NULL,SYSTIMESTAMP);

-- Sports
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,7,1016,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'College cricket team captain',SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,7,1013,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'Football team',SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,7,1025,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'Athletics - 100m and 200m',SYSTIMESTAMP);

-- AI/ML Club
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,8,1015,'president',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'Published paper on CNN-based image classification',SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,8,1001,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'Kaggle competition participant',SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,8,1016,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,NULL,SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,8,1020,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,NULL,SYSTIMESTAMP);

-- E-Cell
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,9,1033,'president',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'Won Smart India Hackathon 2025',SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,9,1012,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,NULL,SYSTIMESTAMP);

-- Photography
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,10,1002,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,'College magazine photographer',SYSTIMESTAMP);
INSERT INTO club_memberships VALUES (seq_member_id.NEXTVAL,10,1006,'member',TO_DATE('2024-08-01','YYYY-MM-DD'),'2025-26',1,NULL,SYSTIMESTAMP);

COMMIT;

SELECT 'Graduation Req    : '||COUNT(*) FROM graduation_requirements;
SELECT 'Internal Marks    : '||COUNT(*) FROM internal_marks;
SELECT 'Arrears           : '||COUNT(*) FROM arrears;
SELECT 'Clubs             : '||COUNT(*) FROM clubs;
SELECT 'Club Memberships  : '||COUNT(*) FROM club_memberships;
