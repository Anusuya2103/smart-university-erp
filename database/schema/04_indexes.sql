-- ============================================================
-- Create Indexes for Performance Optimization
-- ============================================================

-- Index on STUDENTS
CREATE INDEX idx_student_rollno ON students(roll_no);
CREATE INDEX idx_student_dept ON students(dept_id);
CREATE INDEX idx_student_status ON students(status);
CREATE INDEX idx_student_email ON students(email);

-- Index on FACULTY
CREATE INDEX idx_faculty_dept ON faculty(dept_id);
CREATE INDEX idx_faculty_empid ON faculty(employee_id);

-- Index on COURSES
CREATE INDEX idx_course_dept ON courses(dept_id);
CREATE INDEX idx_course_code ON courses(course_code);
CREATE INDEX idx_course_semester ON courses(semester);

-- Index on ENROLLMENTS
CREATE INDEX idx_enroll_student ON enrollments(student_id);
CREATE INDEX idx_enroll_course ON enrollments(course_id);
CREATE INDEX idx_enroll_year ON enrollments(academic_year);

-- Index on TIMETABLE
CREATE INDEX idx_timetable_course ON timetable(course_id);
CREATE INDEX idx_timetable_faculty ON timetable(faculty_id);
CREATE INDEX idx_timetable_day ON timetable(day_of_week);

-- Index on ATTENDANCE
CREATE INDEX idx_att_student ON attendance(student_id);
CREATE INDEX idx_att_course ON attendance(course_id);
CREATE INDEX idx_att_date ON attendance(att_date);

-- Index on EXAM_RESULTS
CREATE INDEX idx_result_student ON exam_results(student_id);
CREATE INDEX idx_result_course ON exam_results(course_id);
CREATE INDEX idx_result_year ON exam_results(academic_year);
CREATE INDEX idx_result_semester ON exam_results(semester);

-- Index on FEES
CREATE INDEX idx_fee_student ON fees(student_id);
CREATE INDEX idx_fee_status ON fees(status);
CREATE INDEX idx_fee_due_date ON fees(due_date);

-- Index on AI_RISK_SCORES
CREATE INDEX idx_risk_student ON ai_risk_scores(student_id);
CREATE INDEX idx_risk_level ON ai_risk_scores(risk_level);

-- Index on AUDIT_LOG
CREATE INDEX idx_audit_table ON audit_log(table_name);
CREATE INDEX idx_audit_record ON audit_log(record_id);
CREATE INDEX idx_audit_changed_at ON audit_log(changed_at);
