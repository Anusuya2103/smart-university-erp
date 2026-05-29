-- ============================================================
-- Trigger: trg_audit_results
-- AFTER INSERT OR UPDATE ON exam_results
-- Records changes in audit_log table
-- ============================================================

CREATE OR REPLACE TRIGGER trg_audit_results
AFTER INSERT OR UPDATE ON exam_results
FOR EACH ROW
DECLARE
    v_old_values CLOB;
    v_new_values CLOB;
BEGIN
    -- Convert old values to CLOB
    IF :OLD.student_id IS NOT NULL THEN
        v_old_values := 'student_id:' || :OLD.student_id || 
                        ', course_id:' || :OLD.course_id ||
                        ', marks_obtained:' || :OLD.marks_obtained ||
                        ', grade:' || NVL(:OLD.grade, 'NULL');
    END IF;
    
    -- Convert new values to CLOB
    v_new_values := 'student_id:' || :NEW.student_id || 
                    ', course_id:' || :NEW.course_id ||
                    ', marks_obtained:' || :NEW.marks_obtained ||
                    ', grade:' || NVL(:NEW.grade, 'NULL');
    
    -- Insert audit record
    INSERT INTO audit_log (
        log_id,
        table_name,
        operation,
        record_id,
        changed_by,
        changed_at,
        old_values,
        new_values
    ) VALUES (
        seq_log_id.NEXTVAL,
        'exam_results',
        CASE WHEN INSERTING THEN 'INSERT' ELSE 'UPDATE' END,
        :NEW.result_id,
        SYS_CONTEXT('USERENV', 'SESSION_USER'),
        SYSTIMESTAMP,
        v_old_values,
        v_new_values
    );
    
END trg_audit_results;
/
