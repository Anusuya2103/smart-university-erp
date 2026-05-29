-- ============================================================
-- View: vw_dept_summary
-- Department analytics with LEFT JOINs
-- Shows: dept_id, dept_name, dept_code, total_students,
-- total_faculty, avg_marks, pass_count, fail_count, pass_percentage
-- ============================================================

CREATE OR REPLACE VIEW vw_dept_summary AS
SELECT 
    d.dept_id,
    d.dept_name,
    d.dept_code,
    COUNT(DISTINCT s.student_id) AS total_students,
    COUNT(DISTINCT f.faculty_id) AS total_faculty,
    ROUND(AVG(er.marks_obtained), 2) AS avg_marks,
    SUM(CASE WHEN er.grade != 'F' THEN 1 ELSE 0 END) AS pass_count,
    SUM(CASE WHEN er.grade = 'F' THEN 1 ELSE 0 END) AS fail_count,
    ROUND(
        SUM(CASE WHEN er.grade != 'F' THEN 1 ELSE 0 END) * 100.0 / 
        NULLIF(SUM(CASE WHEN er.grade IS NOT NULL THEN 1 ELSE 0 END), 0)
    , 2) AS pass_percentage
FROM departments d
LEFT JOIN students s ON d.dept_id = s.dept_id
LEFT JOIN faculty f ON d.dept_id = f.dept_id
LEFT JOIN exam_results er ON s.student_id = er.student_id
GROUP BY d.dept_id, d.dept_name, d.dept_code;

-- Usage:
-- SELECT * FROM vw_dept_summary;
