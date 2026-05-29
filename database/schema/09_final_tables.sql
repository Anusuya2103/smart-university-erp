SET DEFINE OFF
-- ============================================================
-- Final Tables: Salary, Bus Transport, Medical, Exam Schedule
-- Login credentials, Notifications log
-- ============================================================

-- USER CREDENTIALS (login system)
CREATE TABLE user_credentials (
    cred_id         NUMBER PRIMARY KEY,
    username        VARCHAR2(50) NOT NULL UNIQUE,
    password_hash   VARCHAR2(100) NOT NULL,
    role            VARCHAR2(20) NOT NULL,  -- student, faculty, admin, principal, hod
    ref_id          NUMBER,                 -- student_id or faculty_id or admin_id
    is_active       NUMBER(1) DEFAULT 1,
    last_login      TIMESTAMP,
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- SALARY (faculty payroll)
CREATE TABLE faculty_salary (
    salary_id       NUMBER PRIMARY KEY,
    faculty_id      NUMBER REFERENCES faculty(faculty_id),
    month           NUMBER(2),
    year            NUMBER(4),
    basic_pay       NUMBER(10,2),
    da              NUMBER(10,2),   -- Dearness Allowance
    hra             NUMBER(10,2),   -- House Rent Allowance
    ta              NUMBER(10,2),   -- Travel Allowance
    gross_salary    NUMBER(10,2),
    pf_deduction    NUMBER(10,2),   -- Provident Fund
    tax_deduction   NUMBER(10,2),
    net_salary      NUMBER(10,2),
    paid_date       DATE,
    status          VARCHAR2(20) DEFAULT 'paid',
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP,
    CONSTRAINT uk_salary UNIQUE (faculty_id, month, year)
);

-- BUS TRANSPORT
CREATE TABLE bus_routes (
    route_id        NUMBER PRIMARY KEY,
    route_name      VARCHAR2(100),
    route_no        VARCHAR2(10),
    start_point     VARCHAR2(100),
    end_point       VARCHAR2(100),
    stops           VARCHAR2(500),
    departure_time  VARCHAR2(10),
    arrival_time    VARCHAR2(10),
    driver_name     VARCHAR2(100),
    vehicle_no      VARCHAR2(20),
    capacity        NUMBER(3),
    monthly_fee     NUMBER(8,2),
    is_active       NUMBER(1) DEFAULT 1,
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);

CREATE TABLE bus_allocations (
    allocation_id   NUMBER PRIMARY KEY,
    student_id      NUMBER REFERENCES students(student_id),
    route_id        NUMBER REFERENCES bus_routes(route_id),
    boarding_stop   VARCHAR2(100),
    academic_year   VARCHAR2(10),
    monthly_fee     NUMBER(8,2),
    status          VARCHAR2(20) DEFAULT 'active',
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- MEDICAL RECORDS
CREATE TABLE medical_records (
    record_id       NUMBER PRIMARY KEY,
    student_id      NUMBER REFERENCES students(student_id),
    visit_date      DATE NOT NULL,
    complaint       VARCHAR2(300),
    diagnosis       VARCHAR2(300),
    treatment       VARCHAR2(300),
    medicines       VARCHAR2(300),
    doctor_name     VARCHAR2(100),
    follow_up_date  DATE,
    blood_group     VARCHAR2(5),
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- EXAM SCHEDULE
CREATE TABLE exam_schedule (
    schedule_id     NUMBER PRIMARY KEY,
    course_id       NUMBER REFERENCES courses(course_id),
    exam_type       VARCHAR2(30),   -- cia1, cia2, cia3, final, supplementary
    exam_date       DATE,
    start_time      VARCHAR2(10),
    end_time        VARCHAR2(10),
    hall_no         VARCHAR2(20),
    semester        NUMBER,
    academic_year   VARCHAR2(10),
    invigilator_id  NUMBER REFERENCES faculty(faculty_id),
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- LEAVE MANAGEMENT (faculty)
CREATE TABLE faculty_leave (
    leave_id        NUMBER PRIMARY KEY,
    faculty_id      NUMBER REFERENCES faculty(faculty_id),
    leave_type      VARCHAR2(30),   -- casual, medical, earned, duty, maternity
    from_date       DATE,
    to_date         DATE,
    days            NUMBER(3),
    reason          VARCHAR2(300),
    approved_by     NUMBER REFERENCES faculty(faculty_id),
    status          VARCHAR2(20) DEFAULT 'pending',  -- pending, approved, rejected
    applied_date    DATE DEFAULT SYSDATE,
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- Sequences
CREATE SEQUENCE seq_cred_id     START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_salary_id   START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_route_id    START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_busalloc_id START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_medical_id  START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_examsched_id START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_leave_id    START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
