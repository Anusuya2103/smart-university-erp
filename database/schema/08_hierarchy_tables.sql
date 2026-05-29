-- ============================================================
-- University Hierarchy, Faculty Roles & Achievements
-- ============================================================
SET DEFINE OFF

-- COLLEGE ADMINISTRATION
CREATE TABLE college_admin (
    admin_id        NUMBER PRIMARY KEY,
    name            VARCHAR2(100) NOT NULL,
    designation     VARCHAR2(50),  -- Principal, Vice Principal, Dean, Registrar
    qualification   VARCHAR2(200),
    experience_years NUMBER(3),
    email           VARCHAR2(100),
    phone           VARCHAR2(15),
    joined_date     DATE,
    is_active       NUMBER(1) DEFAULT 1,
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- FACULTY ROLES (a faculty can have multiple roles)
CREATE TABLE faculty_roles (
    role_id         NUMBER PRIMARY KEY,
    faculty_id      NUMBER REFERENCES faculty(faculty_id),
    role_type       VARCHAR2(50),
    -- hod, class_incharge, tutor, placement_coord, gate_coord,
    -- exam_cell, admission_incharge, research_coord, lab_incharge,
    -- nss_officer, sports_coord, cultural_coord, anti_ragging,
    -- iqac_coord, industry_liaison, library_incharge
    dept_id         NUMBER REFERENCES departments(dept_id),
    year_or_class   VARCHAR2(20),  -- '1st Year', '2nd Year', 'Section A', etc.
    academic_year   VARCHAR2(10),
    additional_info VARCHAR2(200),
    is_active       NUMBER(1) DEFAULT 1,
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- TUTOR-STUDENT MAPPING (each tutor handles ~15-20 students)
CREATE TABLE tutor_assignments (
    assignment_id   NUMBER PRIMARY KEY,
    tutor_id        NUMBER REFERENCES faculty(faculty_id),
    student_id      NUMBER REFERENCES students(student_id),
    academic_year   VARCHAR2(10),
    assigned_date   DATE DEFAULT SYSDATE,
    notes           VARCHAR2(300),
    is_active       NUMBER(1) DEFAULT 1,
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP,
    CONSTRAINT uk_tutor_student UNIQUE (student_id, academic_year)
);

-- STUDENT ACHIEVEMENTS
CREATE TABLE student_achievements (
    achievement_id  NUMBER PRIMARY KEY,
    student_id      NUMBER REFERENCES students(student_id),
    category        VARCHAR2(50),
    -- academic, technical, sports, cultural, research, gate, placement, nss, ncc
    title           VARCHAR2(200) NOT NULL,
    description     VARCHAR2(500),
    achievement_date DATE,
    level           VARCHAR2(30),  -- college, district, state, national, international
    position        VARCHAR2(30),  -- 1st, 2nd, 3rd, participant, qualified
    award_amount    NUMBER(10,2),
    certificate_no  VARCHAR2(50),
    verified_by     NUMBER REFERENCES faculty(faculty_id),
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- FACULTY ACHIEVEMENTS
CREATE TABLE faculty_achievements (
    achievement_id  NUMBER PRIMARY KEY,
    faculty_id      NUMBER REFERENCES faculty(faculty_id),
    category        VARCHAR2(50),
    -- publication, patent, funded_project, award, fdp, conference, book, consultancy
    title           VARCHAR2(300) NOT NULL,
    description     VARCHAR2(500),
    achievement_date DATE,
    journal_conference VARCHAR2(200),
    impact_factor   NUMBER(5,3),
    funding_amount  NUMBER(12,2),
    funding_agency  VARCHAR2(100),
    co_authors      VARCHAR2(300),
    doi_isbn        VARCHAR2(100),
    level           VARCHAR2(30),  -- national, international
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- DEPARTMENT ACHIEVEMENTS
CREATE TABLE dept_achievements (
    achievement_id  NUMBER PRIMARY KEY,
    dept_id         NUMBER REFERENCES departments(dept_id),
    category        VARCHAR2(50),
    -- accreditation, ranking, placement, research, mou, lab_setup
    title           VARCHAR2(200),
    description     VARCHAR2(500),
    achievement_date DATE,
    awarded_by      VARCHAR2(100),
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- GATE REGISTRATIONS (students appearing for GATE)
CREATE TABLE gate_registrations (
    gate_id         NUMBER PRIMARY KEY,
    student_id      NUMBER REFERENCES students(student_id),
    exam_year       NUMBER(4),
    paper_code      VARCHAR2(10),  -- CS, ME, EC, EE
    registration_no VARCHAR2(30),
    gate_score      NUMBER(6,2),
    gate_rank       NUMBER(8),
    qualified       NUMBER(1) DEFAULT 0,
    college_applied VARCHAR2(200),
    status          VARCHAR2(20) DEFAULT 'registered',
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- FACULTY WORKLOAD (subjects assigned per semester)
CREATE TABLE faculty_workload (
    workload_id     NUMBER PRIMARY KEY,
    faculty_id      NUMBER REFERENCES faculty(faculty_id),
    course_id       NUMBER REFERENCES courses(course_id),
    academic_year   VARCHAR2(10),
    semester        NUMBER,
    section         VARCHAR2(5) DEFAULT 'A',
    hours_per_week  NUMBER(3),
    workload_type   VARCHAR2(20) DEFAULT 'theory',  -- theory, lab, tutorial
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- Sequences
CREATE SEQUENCE seq_admin_id      START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_frole_id      START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_tutor_id      START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_sachieve_id   START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_fachieve_id   START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_dachieve_id   START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_gate_id       START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_workload_id   START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
