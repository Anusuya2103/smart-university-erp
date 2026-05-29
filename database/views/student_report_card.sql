-- ============================================================
-- View: vw_student_report_card
-- Comprehensive report card joining students, departments, 
-- exam_results and courses
-- ============================================================

CREATE OR REPLACE VIEW vw_student_report_card AS
SELECT 
    s.student_id,
    s.roll_no,
    s.first_name || ' ' || s.last_name AS student_name,
    d.dept_name,
    er.semester,
    c.course_code,
    c.course_name,
    c.credits,
    er.exam_type,
    er.marks_obtained,
    er.max_marks,
    er.grade,
    er.academic_year,
    CASE WHEN er.grade = 'F' THEN 'FAIL' ELSE 'PASS' END AS result_status
FROM students s
JOIN departments d ON s.dept_id = d.dept_id
JOIN exam_results er ON s.student_id = er.student_id
JOIN courses c ON er.course_id = c.course_id;

-- Usage examples:
-- SELECT * FROM vw_student_report_card WHERE student_id = 1001;
-- SELECT * FROM vw_student_report_card WHERE roll_no = 'CS001';
