-- ============================================================
-- Trigger: trg_auto_grade
-- BEFORE INSERT OR UPDATE ON exam_results
-- Auto-assigns grade based on marks_obtained
-- ============================================================

CREATE OR REPLACE TRIGGER trg_auto_grade
BEFORE INSERT OR UPDATE ON exam_results
FOR EACH ROW
DECLARE
    v_grade VARCHAR2(5);
BEGIN
    -- Auto-calculate grade based on marks
    -- O >= 90, A+ >= 80, A >= 70, B+ >= 60, B >= 50, C >= 40, F < 40
    CASE
        WHEN :NEW.marks_obtained >= 90 THEN
            v_grade := 'O';
        WHEN :NEW.marks_obtained >= 80 THEN
            v_grade := 'A+';
        WHEN :NEW.marks_obtained >= 70 THEN
            v_grade := 'A';
        WHEN :NEW.marks_obtained >= 60 THEN
            v_grade := 'B+';
        WHEN :NEW.marks_obtained >= 50 THEN
            v_grade := 'B';
        WHEN :NEW.marks_obtained >= 40 THEN
            v_grade := 'C';
        ELSE
            v_grade := 'F';
    END CASE;
    
    -- Set the auto-calculated grade
    :NEW.grade := v_grade;
    
END trg_auto_grade;
/

-- Test: This trigger will automatically assign grades when inserting exam results
-- INSERT INTO exam_results (result_id, student_id, course_id, exam_type, marks_obtained, max_marks, semester, academic_year, exam_date)
-- VALUES (seq_result_id.NEXTVAL, 1001, 301, 'final', 85, 100, 1, '2025-26', SYSDATE);
