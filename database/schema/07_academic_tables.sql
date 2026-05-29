-- ============================================================
-- Academic Progress Tables
-- Internal Marks, Graduation Requirements, Clubs
-- ============================================================

-- INTERNAL MARKS (CIA 1, CIA 2, CIA 3, Assignment)
CREATE TABLE internal_marks (
    internal_id     NUMBER PRIMARY KEY,
    student_id      NUMBER REFERENCES students(student_id),
    course_id       NUMBER REFERENCES courses(course_id),
    semester        NUMBER,
    academic_year   VARCHAR2(10),
    cia1_marks      NUMBER(5,2),   -- out of 50
    cia2_marks      NUMBER(5,2),   -- out of 50
    cia3_marks      NUMBER(5,2),   -- out of 50
    assignment_marks NUMBER(5,2),  -- out of 10
    internal_total  NUMBER(5,2),   -- best 2 of CIA avg + assignment = out of 30
    entered_by      NUMBER REFERENCES faculty(faculty_id),
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP,
    CONSTRAINT uk_internal UNIQUE (student_id, course_id, academic_year)
);

-- GRADUATION REQUIREMENTS per dept per regulation
CREATE TABLE graduation_requirements (
    req_id          NUMBER PRIMARY KEY,
    dept_id         NUMBER REFERENCES departments(dept_id),
    regulation_year VARCHAR2(10),  -- R2021, R2019, R2017
    total_credits   NUMBER(4),     -- e.g. 160
    core_credits    NUMBER(4),     -- mandatory core subjects
    elective_credits NUMBER(4),    -- professional electives
    open_elective_credits NUMBER(4),
    lab_credits     NUMBER(4),
    project_credits NUMBER(4),
    min_cgpa        NUMBER(4,2),   -- min CGPA to graduate
    max_arrears_allowed NUMBER(3), -- max arrears at any point
    total_semesters NUMBER(2),
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- ARREAR TRACKING
CREATE TABLE arrears (
    arrear_id       NUMBER PRIMARY KEY,
    student_id      NUMBER REFERENCES students(student_id),
    course_id       NUMBER REFERENCES courses(course_id),
    failed_semester NUMBER,
    failed_year     VARCHAR2(10),
    attempt_no      NUMBER(2) DEFAULT 1,
    cleared         NUMBER(1) DEFAULT 0,
    cleared_semester NUMBER,
    cleared_year    VARCHAR2(10),
    cleared_marks   NUMBER(5,2),
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- CLUBS
CREATE TABLE clubs (
    club_id         NUMBER PRIMARY KEY,
    club_name       VARCHAR2(100) NOT NULL,
    club_type       VARCHAR2(30),  -- technical, cultural, sports, social, professional
    description     VARCHAR2(500),
    coordinator_id  NUMBER REFERENCES faculty(faculty_id),
    founded_year    NUMBER(4),
    is_active       NUMBER(1) DEFAULT 1,
    meeting_schedule VARCHAR2(100),
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- CLUB MEMBERSHIPS
CREATE TABLE club_memberships (
    membership_id   NUMBER PRIMARY KEY,
    club_id         NUMBER REFERENCES clubs(club_id),
    student_id      NUMBER REFERENCES students(student_id),
    role            VARCHAR2(30) DEFAULT 'member',  -- president, secretary, treasurer, member
    joined_date     DATE DEFAULT SYSDATE,
    academic_year   VARCHAR2(10),
    is_active       NUMBER(1) DEFAULT 1,
    achievements    VARCHAR2(300),
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP,
    CONSTRAINT uk_club_member UNIQUE (club_id, student_id, academic_year)
);

-- CGPA VIEW
CREATE OR REPLACE VIEW vw_student_cgpa AS
SELECT
    s.student_id,
    s.roll_no,
    s.first_name || ' ' || s.last_name AS student_name,
    d.dept_name,
    s.semester AS current_semester,
    COUNT(DISTINCT er.course_id) AS subjects_appeared,
    SUM(CASE WHEN er.grade != 'F' AND er.exam_type='final' THEN 1 ELSE 0 END) AS subjects_cleared,
    SUM(CASE WHEN er.grade = 'F' AND er.exam_type='final' THEN 1 ELSE 0 END) AS active_arrears,
    SUM(CASE WHEN er.grade != 'F' AND er.exam_type='final' THEN c.credits ELSE 0 END) AS credits_earned,
    ROUND(
        SUM(CASE WHEN er.exam_type='final' AND er.grade IS NOT NULL THEN
            CASE er.grade
                WHEN 'O'  THEN 10 * c.credits
                WHEN 'A+' THEN 9  * c.credits
                WHEN 'A'  THEN 8  * c.credits
                WHEN 'B+' THEN 7  * c.credits
                WHEN 'B'  THEN 6  * c.credits
                WHEN 'C'  THEN 5  * c.credits
                ELSE 0
            END
        ELSE 0 END) /
        NULLIF(SUM(CASE WHEN er.exam_type='final' AND er.grade IS NOT NULL
            THEN c.credits ELSE 0 END), 0)
    , 2) AS cgpa
FROM students s
JOIN departments d ON s.dept_id = d.dept_id
LEFT JOIN exam_results er ON s.student_id = er.student_id
LEFT JOIN courses c ON er.course_id = c.course_id
GROUP BY s.student_id, s.roll_no, s.first_name, s.last_name, d.dept_name, s.semester;

-- SEM-WISE PERFORMANCE VIEW
CREATE OR REPLACE VIEW vw_sem_performance AS
SELECT
    er.student_id,
    er.semester,
    er.academic_year,
    COUNT(DISTINCT er.course_id) AS subjects,
    SUM(CASE WHEN er.grade != 'F' THEN 1 ELSE 0 END) AS passed,
    SUM(CASE WHEN er.grade = 'F' THEN 1 ELSE 0 END) AS failed,
    SUM(CASE WHEN er.grade != 'F' THEN c.credits ELSE 0 END) AS credits_earned,
    ROUND(AVG(er.marks_obtained), 2) AS avg_marks,
    ROUND(
        SUM(CASE WHEN er.grade IS NOT NULL THEN
            CASE er.grade WHEN 'O' THEN 10 WHEN 'A+' THEN 9 WHEN 'A' THEN 8
                WHEN 'B+' THEN 7 WHEN 'B' THEN 6 WHEN 'C' THEN 5 ELSE 0 END * c.credits
        ELSE 0 END) /
        NULLIF(SUM(CASE WHEN er.grade IS NOT NULL THEN c.credits ELSE 0 END), 0)
    , 2) AS sgpa
FROM exam_results er
JOIN courses c ON er.course_id = c.course_id
WHERE er.exam_type = 'final'
GROUP BY er.student_id, er.semester, er.academic_year;

-- Sequences
CREATE SEQUENCE seq_internal_id  START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_req_id       START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_arrear_id    START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_club_id      START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_member_id    START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
