-- ============================================================
-- Tamil Nadu TNEA Admission Counselling System
-- Government 65% | Management 35% | NRI | Sports | Ex-Servicemen
-- ============================================================

-- SEAT MATRIX per department per quota
CREATE TABLE seat_matrix (
    matrix_id       NUMBER PRIMARY KEY,
    dept_id         NUMBER REFERENCES departments(dept_id),
    academic_year   VARCHAR2(10),
    total_seats     NUMBER(4),
    govt_seats      NUMBER(4),   -- 65% Government quota (TNEA)
    mgmt_seats      NUMBER(4),   -- 30% Management quota
    nri_seats       NUMBER(4),   -- 5% NRI/Foreign quota
    sports_seats    NUMBER(4),   -- Horizontal reservation
    exsm_seats      NUMBER(4),   -- Ex-servicemen horizontal
    sc_seats        NUMBER(4),   -- SC reservation within govt
    st_seats        NUMBER(4),   -- ST reservation within govt
    obc_seats       NUMBER(4),   -- OBC/MBC reservation within govt
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- ADMISSION APPLICATIONS
CREATE TABLE admission_applications (
    application_id  NUMBER PRIMARY KEY,
    application_no  VARCHAR2(20) NOT NULL UNIQUE,
    applicant_name  VARCHAR2(100) NOT NULL,
    dob             DATE,
    gender          VARCHAR2(10),
    community       VARCHAR2(20),  -- OC, BC, MBC, SC, ST, BCM
    religion        VARCHAR2(30),
    phone           VARCHAR2(15),
    email           VARCHAR2(100),
    parent_name     VARCHAR2(100),
    parent_phone    VARCHAR2(15),
    address         VARCHAR2(500),
    district        VARCHAR2(50),
    state           VARCHAR2(50) DEFAULT 'Tamil Nadu',
    -- Academic details
    hsc_board       VARCHAR2(50),  -- State Board, CBSE, ICSE
    hsc_school      VARCHAR2(200),
    hsc_year        NUMBER(4),
    hsc_total_marks NUMBER(5,2),
    hsc_max_marks   NUMBER(5,2),
    hsc_percentage  NUMBER(5,2),
    physics_marks   NUMBER(5,2),
    chemistry_marks NUMBER(5,2),
    maths_marks     NUMBER(5,2),
    pcm_total       NUMBER(5,2),
    -- Entrance exam
    tnea_rank       NUMBER(8),
    jee_rank        NUMBER(8),
    -- Quota details
    quota_type      VARCHAR2(30),  -- govt_tnea, management, nri, sports, ex_servicemen
    reservation_category VARCHAR2(20),
    first_choice_dept NUMBER REFERENCES departments(dept_id),
    second_choice_dept NUMBER REFERENCES departments(dept_id),
    third_choice_dept  NUMBER REFERENCES departments(dept_id),
    -- Status
    status          VARCHAR2(20) DEFAULT 'applied',  -- applied, shortlisted, allotted, admitted, rejected, cancelled
    allotted_dept   NUMBER REFERENCES departments(dept_id),
    allotted_round  NUMBER(1),
    admission_date  DATE,
    student_id      NUMBER REFERENCES students(student_id),
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- COUNSELLING ROUNDS (TNEA rounds)
CREATE TABLE counselling_rounds (
    round_id        NUMBER PRIMARY KEY,
    academic_year   VARCHAR2(10),
    round_no        NUMBER(1),    -- 1, 2, 3 (supplementary)
    round_name      VARCHAR2(50), -- Round 1, Round 2, Supplementary
    quota_type      VARCHAR2(30), -- govt_tnea, management, nri, sports
    start_date      DATE,
    end_date        DATE,
    result_date     DATE,
    reporting_start DATE,
    reporting_end   DATE,
    status          VARCHAR2(20) DEFAULT 'upcoming',  -- upcoming, ongoing, completed
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- SEAT ALLOTMENTS (per round)
CREATE TABLE seat_allotments (
    allotment_id    NUMBER PRIMARY KEY,
    application_id  NUMBER REFERENCES admission_applications(application_id),
    round_id        NUMBER REFERENCES counselling_rounds(round_id),
    dept_id         NUMBER REFERENCES departments(dept_id),
    quota_type      VARCHAR2(30),
    reservation_category VARCHAR2(20),
    allotment_status VARCHAR2(20) DEFAULT 'allotted',  -- allotted, accepted, rejected, upgraded
    allotment_date  DATE DEFAULT SYSDATE,
    acceptance_deadline DATE,
    fee_paid        NUMBER(1) DEFAULT 0,
    fee_amount      NUMBER(10,2),
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- DOCUMENT VERIFICATION
CREATE TABLE document_verification (
    doc_id          NUMBER PRIMARY KEY,
    application_id  NUMBER REFERENCES admission_applications(application_id),
    doc_type        VARCHAR2(50),  -- hsc_marksheet, community_cert, transfer_cert, etc.
    doc_status      VARCHAR2(20) DEFAULT 'pending',  -- pending, verified, rejected
    verified_by     NUMBER REFERENCES faculty(faculty_id),
    verified_date   DATE,
    remarks         VARCHAR2(300),
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- Sequences
CREATE SEQUENCE seq_matrix_id      START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_application_id START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_round_id       START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_allotment_id   START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_doc_id         START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_session_id     START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;

-- ACADEMIC COUNSELLING (renamed from therapy to proper academic mentoring)
CREATE TABLE academic_counselling (
    session_id      NUMBER PRIMARY KEY,
    student_id      NUMBER REFERENCES students(student_id),
    counsellor_id   NUMBER REFERENCES faculty(faculty_id),
    session_date    DATE NOT NULL,
    session_type    VARCHAR2(50),  -- academic_backlog, career_guidance, parent_meeting, disciplinary
    concern         VARCHAR2(500),
    action_taken    VARCHAR2(500),
    follow_up_date  DATE,
    parent_informed NUMBER(1) DEFAULT 0,
    status          VARCHAR2(20) DEFAULT 'open',
    created_at      TIMESTAMP DEFAULT SYSTIMESTAMP
);
