-- ============================================================
-- Cursor: at_risk_students
-- Explicit cursor to find students with attendance < 75% OR avg marks < 50
-- Shows roll_no, name, dept, attendance_pct, avg_marks
-- ============================================================

-- Anonymous PL/SQL block demonstrating explicit cursor
DECLARE
    -- Define cursor with complex aggregation
    CURSOR c_at_risk IS
        SELECT 
            s.roll_no,
            s.first_name || ' ' || s.last_name AS student_name,
            d.dept_name,
            ROUND(
                (SELECT COUNT(*) * 100.0 / NULLIF(COUNT(a.att_id), 0)
                 FROM attendance a 
                 WHERE a.student_id = s.student_id AND a.is_present = 1)
            , 2) AS attendance_pct,
            ROUND(AVG(er.marks_obtained), 2) AS avg_marks
        FROM students s
        JOIN departments d ON s.dept_id = d.dept_id
        LEFT JOIN attendance a ON s.student_id = a.student_id
        LEFT JOIN exam_results er ON s.student_id = er.student_id
        GROUP BY s.student_id, s.roll_no, s.first_name, s.last_name, d.dept_name
        HAVING 
            (SELECT COUNT(*) * 100.0 / NULLIF(COUNT(a.att_id), 0)
             FROM attendance a 
             WHERE a.student_id = s.student_id) < 75
            OR AVG(er.marks_obtained) < 50
        ORDER BY avg_marks ASC, attendance_pct ASC;
    
    -- Record type
    v_rec c_at_risk%ROWTYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('           AT-RISK STUDENTS');
    DBMS_OUTPUT.PUT_LINE('   (Attendance < 75% OR Average Marks < 50)');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE(RPAD('Roll No', 12) || RPAD('Student Name', 25) || 
                        RPAD('Department', 15) || RPAD('Attendance %', 14) || 'Avg Marks');
    DBMS_OUTPUT.PUT_LINE('------------------------------------------------------------');
    
    -- Open cursor
    OPEN c_at_risk;
    
    -- Fetch first row
    FETCH c_at_risk INTO v_rec;
    
    -- Check if any at-risk students
    IF c_at_risk%NOTFOUND THEN
        DBMS_OUTPUT.PUT_LINE('No at-risk students found.');
    END IF;
    
    -- Loop through results
    WHILE c_at_risk%FOUND LOOP
        DBMS_OUTPUT.PUT_LINE(
            RPAD(v_rec.roll_no, 12) ||
            RPAD(v_rec.student_name, 25) ||
            RPAD(v_rec.dept_name, 15) ||
            RPAD(NVL(TO_CHAR(v_rec.attendance_pct), 'N/A'), 14) ||
            NVL(TO_CHAR(v_rec.avg_marks), 'N/A')
        );
        
        FETCH c_at_risk INTO v_rec;
    END LOOP;
    
    -- Close cursor
    CLOSE c_at_risk;
    
    DBMS_OUTPUT.PUT_LINE('============================================================');
    
EXCEPTION
    WHEN OTHERS THEN
        IF c_at_risk%ISOPEN THEN
            CLOSE c_at_risk;
        END IF;
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || SQLERRM);
END;
/
