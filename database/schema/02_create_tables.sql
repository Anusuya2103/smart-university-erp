-- ============================================================
-- Create All Tables for University Management System
-- Oracle 21c XE - All tables in 3NF with proper foreign keys
-- ============================================================

-- 1. DEPARTMENTS table
CREATE TABLE departments (
    dept_id NUMBER PRIMARY KEY,
    dept_name VARCHAR2(100) NOT NULL,
    dept_code VARCHAR2(10) NOT NULL UNIQUE,
    hod_name VARCHAR2(100),
    budget NUMBER(15, 2),
    established DATE,
    created_at TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- 2. STUDENTS table
CREATE TABLE students (
    student_id NUMBER PRIMARY KEY,
    roll_no VARCHAR2(20) NOT NULL UNIQUE,
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    dob DATE,
    gender VARCHAR2(10),
    email VARCHAR2(100) UNIQUE,
    phone VARCHAR2(20),
    dept_id NUMBER REFERENCES departments(dept_id),
    semester NUMBER,
    year_of_join NUMBER,
    status VARCHAR2(20) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- 3. FACULTY table
CREATE TABLE faculty (
    faculty_id NUMBER PRIMARY KEY,
    employee_id VARCHAR2(20) NOT NULL UNIQUE,
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    email VARCHAR2(100) UNIQUE,
    phone VARCHAR2(20),
    dept_id NUMBER REFERENCES departments(dept_id),
    designation VARCHAR2(50),
    salary NUMBER(12, 2),
    join_date DATE,
    status VARCHAR2(20) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- 4. COURSES table
CREATE TABLE courses (
    course_id NUMBER PRIMARY KEY,
    course_code VARCHAR2(20) NOT NULL UNIQUE,
    course_name VARCHAR2(100) NOT NULL,
    dept_id NUMBER REFERENCES departments(dept_id),
    credits NUMBER(2),
    semester NUMBER,
    course_type VARCHAR2(30),
    max_students NUMBER(4),
    created_at TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- 5. ENROLLMENTS table
CREATE TABLE enrollments (
    enrollment_id NUMBER PRIMARY KEY,
    student_id NUMBER REFERENCES students(student_id),
    course_id NUMBER REFERENCES courses(course_id),
    faculty_id NUMBER REFERENCES faculty(faculty_id),
    academic_year VARCHAR2(10),
    semester NUMBER,
    enroll_date DATE DEFAULT SYSDATE,
    status VARCHAR2(20) DEFAULT 'enrolled',
    CONSTRAINT uk_student_course_year UNIQUE (student_id, course_id, academic_year)
);

-- 6. TIMETABLE table
CREATE TABLE timetable (
    slot_id NUMBER PRIMARY KEY,
    course_id NUMBER REFERENCES courses(course_id),
    faculty_id NUMBER REFERENCES faculty(faculty_id),
    room_no VARCHAR2(20),
    day_of_week VARCHAR2(15),
    start_time VARCHAR2(10),
    end_time VARCHAR2(10),
    academic_year VARCHAR2(10),
    semester NUMBER
);

-- 7. ATTENDANCE table
CREATE TABLE attendance (
    att_id NUMBER PRIMARY KEY,
    student_id NUMBER REFERENCES students(student_id),
    course_id NUMBER REFERENCES courses(course_id),
    att_date DATE NOT NULL,
    is_present NUMBER(1) CHECK (is_present IN (0, 1)),
    marked_by NUMBER REFERENCES faculty(faculty_id),
    created_at TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- 8. EXAM_RESULTS table
CREATE TABLE exam_results (
    result_id NUMBER PRIMARY KEY,
    student_id NUMBER REFERENCES students(student_id),
    course_id NUMBER REFERENCES courses(course_id),
    exam_type VARCHAR2(30),
    marks_obtained NUMBER(5, 2),
    max_marks NUMBER(5, 2),
    grade VARCHAR2(5),
    semester NUMBER,
    academic_year VARCHAR2(10),
    exam_date DATE,
    created_at TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- 9. FEES table
CREATE TABLE fees (
    fee_id NUMBER PRIMARY KEY,
    student_id NUMBER REFERENCES students(student_id),
    fee_type VARCHAR2(50),
    amount NUMBER(10, 2),
    due_date DATE,
    paid_date DATE,
    status VARCHAR2(20) DEFAULT 'pending',
    academic_year VARCHAR2(10),
    created_at TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- 10. AI_RISK_SCORES table
CREATE TABLE ai_risk_scores (
    risk_id NUMBER PRIMARY KEY,
    student_id NUMBER REFERENCES students(student_id),
    risk_score NUMBER(5, 2),
    risk_level VARCHAR2(20),
    factors VARCHAR2(500),
    generated_at TIMESTAMP DEFAULT SYSTIMESTAMP,
    reviewed_by NUMBER REFERENCES faculty(faculty_id),
    reviewed_at TIMESTAMP
);

-- 11. AUDIT_LOG table
CREATE TABLE audit_log (
    log_id NUMBER PRIMARY KEY,
    table_name VARCHAR2(50),
    operation VARCHAR2(20),
    record_id NUMBER,
    changed_by VARCHAR2(50),
    changed_at TIMESTAMP DEFAULT SYSTIMESTAMP,
    old_values CLOB,
    new_values CLOB
);

-- Add comments for documentation
COMMENT ON TABLE departments IS 'Stores department information';
COMMENT ON TABLE students IS 'Stores student personal and academic information';
COMMENT ON TABLE faculty IS 'Stores faculty/employee information';
COMMENT ON TABLE courses IS 'Stores course catalog';
COMMENT ON TABLE enrollments IS 'Tracks student course enrollments';
COMMENT ON TABLE timetable IS 'Stores weekly class schedule';
COMMENT ON TABLE attendance IS 'Daily student attendance records';
COMMENT ON TABLE exam_results IS 'Student examination results and grades';
COMMENT ON TABLE fees IS 'Fee structure and payment tracking';
COMMENT ON TABLE ai_risk_scores IS 'AI-generated risk assessment scores';
COMMENT ON TABLE audit_log IS 'Immutable audit trail for all DML operations';
