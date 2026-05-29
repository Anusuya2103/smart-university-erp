-- ============================================================
-- Cursor: dept_results
-- Explicit cursor to group exam_results by department
-- Shows dept_name, total_students, avg_marks, pass_count, fail_count
-- Uses explicit OPEN / FETCH / CLOSE pattern
-- ============================================================

-- Anonymous PL/SQL block demonstrating explicit cursor
DECLARE
    -- Define the cursor with explicit query
    CURSOR c_dept_results IS
        SELECT 
            d.dept_name,
            COUNT(DISTINCT s.student_id) AS total_students,
            ROUND(AVG(er.marks_obtained), 2) AS avg_marks,
            SUM(CASE WHEN er.grade != 'F' THEN 1 ELSE 0 END) AS pass_count,
            SUM(CASE WHEN er.grade = 'F' THEN 1 ELSE 0 END) AS fail_count
        FROM departments d
        LEFT JOIN students s ON d.dept_id = s.dept_id
        LEFT JOIN exam_results er ON s.student_id = er.student_id
        GROUP BY d.dept_id, d.dept_name
        ORDER BY d.dept_name;
    
    -- Record type to hold fetched data
    v_rec c_dept_results%ROWTYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('           DEPARTMENT WISE RESULTS');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE(RPAD('Department', 20) || RPAD('Students', 10) || 
                        RPAD('Avg Marks', 12) || RPAD('Pass', 8) || 'Fail');
    DBMS_OUTPUT.PUT_LINE('------------------------------------------------------------');
    
    -- Open the cursor
    OPEN c_dept_results;
    
    -- Fetch first row
    FETCH c_dept_results INTO v_rec;
    
    -- Loop through all rows
    WHILE c_dept_results%FOUND LOOP
        DBMS_OUTPUT.PUT_LINE(
            RPAD(v_rec.dept_name, 20) ||
            RPAD(NVL(TO_CHAR(v_rec.total_students), '0'), 10) ||
            RPAD(NVL(TO_CHAR(v_rec.avg_marks), 'N/A'), 12) ||
            RPAD(NVL(TO_CHAR(v_rec.pass_count), '0'), 8) ||
            NVL(TO_CHAR(v_rec.fail_count), '0')
        );
        
        -- Fetch next row
        FETCH c_dept_results INTO v_rec;
    END LOOP;
    
    -- Close the cursor
    CLOSE c_dept_results;
    
    DBMS_OUTPUT.PUT_LINE('============================================================');
    
EXCEPTION
    WHEN OTHERS THEN
        IF c_dept_results%ISOPEN THEN
            CLOSE c_dept_results;
        END IF;
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || SQLERRM);
END;
/

-- Also create as a reusable view for application use
CREATE OR REPLACE VIEW vw_dept_results AS
SELECT 
    d.dept_name,
    COUNT(DISTINCT s.student_id) AS total_students,
    ROUND(AVG(er.marks_obtained), 2) AS avg_marks,
    SUM(CASE WHEN er.grade != 'F' THEN 1 ELSE 0 END) AS pass_count,
    SUM(CASE WHEN er.grade = 'F' THEN 1 ELSE 0 END) AS fail_count
FROM departments d
LEFT JOIN students s ON d.dept_id = s.dept_id
LEFT JOIN exam_results er ON s.student_id = er.student_id
GROUP BY d.dept_id, d.dept_name;
