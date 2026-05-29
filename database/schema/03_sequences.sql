-- ============================================================
-- Create Sequences for Auto-Increment
-- Oracle uses sequences (not AUTO_INCREMENT like MySQL)
-- ============================================================

-- Sequence for DEPARTMENTS
CREATE SEQUENCE seq_dept_id
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

-- Sequence for STUDENTS (start at 1001)
CREATE SEQUENCE seq_student_id
    START WITH 1001
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

-- Sequence for FACULTY (start at 201)
CREATE SEQUENCE seq_faculty_id
    START WITH 201
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

-- Sequence for COURSES (start at 301)
CREATE SEQUENCE seq_course_id
    START WITH 301
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

-- Sequence for ENROLLMENTS
CREATE SEQUENCE seq_enroll_id
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

-- Sequence for TIMETABLE
CREATE SEQUENCE seq_timetable_id
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

-- Sequence for ATTENDANCE
CREATE SEQUENCE seq_att_id
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

-- Sequence for EXAM_RESULTS
CREATE SEQUENCE seq_result_id
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

-- Sequence for FEES
CREATE SEQUENCE seq_fee_id
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

-- Sequence for AI_RISK_SCORES
CREATE SEQUENCE seq_risk_id
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

-- Sequence for AUDIT_LOG
CREATE SEQUENCE seq_log_id
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;
