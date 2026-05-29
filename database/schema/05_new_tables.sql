-- ============================================================
-- New Tables: Counselling, Transfers, Hostel, Library,
--             Placements, Grievances, Notifications, Events
-- ============================================================

-- COUNSELLING_SESSIONS
CREATE TABLE counselling_sessions (
    session_id    NUMBER PRIMARY KEY,
    student_id    NUMBER REFERENCES students(student_id),
    counsellor_id NUMBER REFERENCES faculty(faculty_id),
    session_date  DATE NOT NULL,
    session_type  VARCHAR2(50),   -- academic, personal, career, mental_health
    concern       VARCHAR2(500),
    action_taken  VARCHAR2(500),
    follow_up_date DATE,
    status        VARCHAR2(20) DEFAULT 'open',  -- open, resolved, follow_up
    created_at    TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- STUDENT_TRANSFERS (polytechnic lateral entry, inter-college transfers)
CREATE TABLE student_transfers (
    transfer_id      NUMBER PRIMARY KEY,
    student_id       NUMBER REFERENCES students(student_id),
    transfer_type    VARCHAR2(30),  -- lateral_entry, inter_college, polytechnic
    from_institution VARCHAR2(200),
    from_course      VARCHAR2(100),
    from_semester    NUMBER,
    admitted_semester NUMBER,
    transfer_date    DATE,
    reason           VARCHAR2(500),
    approved_by      NUMBER REFERENCES faculty(faculty_id),
    status           VARCHAR2(20) DEFAULT 'approved',
    documents_verified NUMBER(1) DEFAULT 0,
    created_at       TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- HOSTEL_ALLOTMENTS
CREATE TABLE hostel_allotments (
    allotment_id  NUMBER PRIMARY KEY,
    student_id    NUMBER REFERENCES students(student_id),
    hostel_name   VARCHAR2(100),
    room_no       VARCHAR2(20),
    room_type     VARCHAR2(30),  -- single, double, triple
    floor_no      NUMBER,
    academic_year VARCHAR2(10),
    check_in_date DATE,
    check_out_date DATE,
    monthly_fee   NUMBER(8,2),
    status        VARCHAR2(20) DEFAULT 'active',
    created_at    TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- LIBRARY_TRANSACTIONS
CREATE TABLE library_transactions (
    txn_id        NUMBER PRIMARY KEY,
    student_id    NUMBER REFERENCES students(student_id),
    book_title    VARCHAR2(200),
    book_isbn     VARCHAR2(30),
    author        VARCHAR2(100),
    issue_date    DATE NOT NULL,
    due_date      DATE NOT NULL,
    return_date   DATE,
    fine_amount   NUMBER(6,2) DEFAULT 0,
    status        VARCHAR2(20) DEFAULT 'issued',  -- issued, returned, overdue
    created_at    TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- PLACEMENTS
CREATE TABLE placements (
    placement_id  NUMBER PRIMARY KEY,
    student_id    NUMBER REFERENCES students(student_id),
    company_name  VARCHAR2(200),
    job_role      VARCHAR2(100),
    package_lpa   NUMBER(6,2),   -- in lakhs per annum
    placement_type VARCHAR2(30), -- campus, off_campus, internship
    placement_date DATE,
    offer_status  VARCHAR2(20) DEFAULT 'offered',  -- offered, accepted, rejected
    location      VARCHAR2(100),
    created_at    TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- GRIEVANCES
CREATE TABLE grievances (
    grievance_id  NUMBER PRIMARY KEY,
    student_id    NUMBER REFERENCES students(student_id),
    category      VARCHAR2(50),  -- academic, hostel, fees, faculty, infrastructure
    subject       VARCHAR2(200),
    description   VARCHAR2(1000),
    filed_date    DATE DEFAULT SYSDATE,
    assigned_to   NUMBER REFERENCES faculty(faculty_id),
    resolution    VARCHAR2(500),
    resolved_date DATE,
    status        VARCHAR2(20) DEFAULT 'open',  -- open, in_progress, resolved, closed
    priority      VARCHAR2(10) DEFAULT 'medium', -- low, medium, high
    created_at    TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- NOTIFICATIONS
CREATE TABLE notifications (
    notif_id      NUMBER PRIMARY KEY,
    title         VARCHAR2(200),
    message       VARCHAR2(1000),
    target_role   VARCHAR2(20),  -- student, faculty, admin, all
    dept_id       NUMBER REFERENCES departments(dept_id),
    created_by    NUMBER REFERENCES faculty(faculty_id),
    is_active     NUMBER(1) DEFAULT 1,
    created_at    TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- EVENTS
CREATE TABLE events (
    event_id      NUMBER PRIMARY KEY,
    event_name    VARCHAR2(200),
    event_type    VARCHAR2(50),  -- cultural, technical, sports, seminar, workshop
    description   VARCHAR2(500),
    event_date    DATE,
    venue         VARCHAR2(100),
    organizer     VARCHAR2(100),
    dept_id       NUMBER REFERENCES departments(dept_id),
    max_participants NUMBER,
    registration_open NUMBER(1) DEFAULT 1,
    created_at    TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- EVENT_REGISTRATIONS
CREATE TABLE event_registrations (
    reg_id        NUMBER PRIMARY KEY,
    event_id      NUMBER REFERENCES events(event_id),
    student_id    NUMBER REFERENCES students(student_id),
    registered_at TIMESTAMP DEFAULT SYSTIMESTAMP,
    status        VARCHAR2(20) DEFAULT 'registered'
);

-- SCHOLARSHIPS
CREATE TABLE scholarships (
    scholarship_id NUMBER PRIMARY KEY,
    student_id     NUMBER REFERENCES students(student_id),
    scheme_name    VARCHAR2(200),
    amount         NUMBER(10,2),
    academic_year  VARCHAR2(10),
    awarded_date   DATE,
    status         VARCHAR2(20) DEFAULT 'awarded',
    created_at     TIMESTAMP DEFAULT SYSTIMESTAMP
);

-- Sequences for new tables
CREATE SEQUENCE seq_session_id    START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_transfer_id   START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_hostel_id     START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_lib_id        START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_placement_id  START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_grievance_id  START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_notif_id      START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_event_id      START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_event_reg_id  START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_scholarship_id START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
