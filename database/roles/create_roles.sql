-- ============================================================
-- Create Roles for Role-Based Access Control (RBAC)
-- Three roles: student_role, faculty_role, admin_role
-- ============================================================

-- Create the roles
CREATE ROLE student_role;
CREATE ROLE faculty_role;
CREATE ROLE admin_role;

-- ============================================================
-- STUDENT ROLE PRIVILEGES
-- ============================================================
-- Students can view their own data, courses, timetable, fees
GRANT SELECT ON vw_student_report_card TO student_role;
GRANT SELECT ON vw_topper_list TO student_role;
GRANT SELECT ON vw_dept_summary TO student_role;
GRANT SELECT ON courses TO student_role;
GRANT SELECT ON timetable TO student_role;
GRANT SELECT ON fees TO student_role;
GRANT SELECT ON enrollments TO student_role;

-- ============================================================
-- FACULTY ROLE PRIVILEGES
-- ============================================================
-- Faculty can view all students, and manage exam results and attendance
GRANT SELECT ON students TO faculty_role;
GRANT SELECT ON vw_student_report_card TO faculty_role;
GRANT SELECT ON vw_topper_list TO faculty_role;
GRANT SELECT ON vw_dept_summary TO faculty_role;
GRANT SELECT, INSERT, UPDATE ON exam_results TO faculty_role;
GRANT SELECT, INSERT, UPDATE ON attendance TO faculty_role;
GRANT SELECT ON courses TO faculty_role;
GRANT SELECT ON faculty TO faculty_role;
GRANT SELECT ON enrollments TO faculty_role;
GRANT SELECT ON timetable TO faculty_role;

-- ============================================================
-- ADMIN ROLE PRIVILEGES
-- ============================================================
-- Admin has full access to all tables
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON students TO admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON faculty TO admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON courses TO admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON enrollments TO admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON timetable TO admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON attendance TO admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON exam_results TO admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON fees TO admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ai_risk_scores TO admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_log TO admin_role;

-- Admin can also access views
GRANT SELECT ON vw_student_report_card TO admin_role;
GRANT SELECT ON vw_topper_list TO admin_role;
GRANT SELECT ON vw_dept_summary TO admin_role;

-- ============================================================
-- Grant roles to users (example)
-- ============================================================
-- GRANT student_role TO student_user1;
-- GRANT faculty_role TO faculty_user1;
-- GRANT admin_role TO admin_user1;
