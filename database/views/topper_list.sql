-- ============================================================
-- View: vw_topper_list
-- One topper per course per academic_year
-- Uses correlated subquery to find max marks per course
-- ============================================================

CREATE OR REPLACE VIEW vw_topper_list AS
SELECT 
    c.course_code,
    c.course_name,
    d.dept_name,
    s.roll_no,
    s.first_name || ' ' || s.last_name AS topper_name,
    er.marks_obtained AS highest_marks,
    er.grade,
    er.academic_year
FROM exam_results er
JOIN courses c ON er.course_id = c.course_id
JOIN departments d ON c.dept_id = d.dept_id
JOIN students s ON er.student_id = s.student_id
WHERE er.marks_obtained = (
    SELECT MAX(er2.marks_obtained)
    FROM exam_results er2
    WHERE er2.course_id = er.course_id
    AND er2.academic_year = er.academic_year
)
ORDER BY c.course_code, er.academic_year;

-- Usage examples:
-- SELECT * FROM vw_topper_list WHERE academic_year = '2025-26';
-- SELECT * FROM vw_topper_list WHERE course_code = 'CS301';
