-- ============================================================
-- Procedure: proc_fee_defaulters
-- Finds all students with overdue/pending fees
-- Shows roll_no, name, dept, amount, days overdue
-- ============================================================

CREATE OR REPLACE PROCEDURE proc_fee_defaulters(
    p_acad_year IN VARCHAR2
)
IS
    -- Variables
    v_roll_no VARCHAR2(20);
    v_student_name VARCHAR2(100);
    v_dept_name VARCHAR2(100);
    v_fee_type VARCHAR2(50);
    v_amount NUMBER(10, 2);
    v_due_date DATE;
    v_days_overdue NUMBER(5);
    v_count NUMBER(3) := 0;
    
    -- Explicit cursor for defaulters
    CURSOR c_defaulters IS
        SELECT 
            s.roll_no,
            s.first_name || ' ' || s.last_name AS student_name,
            d.dept_name,
            f.fee_type,
            f.amount,
            f.due_date,
            TRUNC(SYSDATE - f.due_date) AS days_overdue
        FROM fees f
        JOIN students s ON f.student_id = s.student_id
        JOIN departments d ON s.dept_id = d.dept_id
        WHERE f.academic_year = p_acad_year
        AND f.status IN ('pending', 'overdue')
        AND f.due_date < SYSDATE
        ORDER BY days_overdue DESC;
        
    -- Record type
    v_rec c_defaulters%ROWTYPE;
    
    e_no_defaulters EXCEPTION;
BEGIN
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('            FEE DEFAULTERS REPORT');
    DBMS_OUTPUT.PUT_LINE('            Academic Year: ' || p_acad_year);
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE(RPAD('Roll No', 12) || RPAD('Student Name', 25) || 
                        RPAD('Department', 15) || RPAD('Fee Type', 12) ||
                        RPAD('Amount', 12) || 'Days Overdue');
    DBMS_OUTPUT.PUT_LINE('------------------------------------------------------------');
    
    -- Open cursor
    OPEN c_defaulters;
    FETCH c_defaulters INTO v_rec;
    
    IF c_defaulters%NOTFOUND THEN
        CLOSE c_defaulters;
        RAISE e_no_defaulters;
    END IF;
    
    -- Loop through defaulters
    WHILE c_defaulters%FOUND LOOP
        DBMS_OUTPUT.PUT_LINE(
            RPAD(v_rec.roll_no, 12) ||
            RPAD(v_rec.student_name, 25) ||
            RPAD(v_rec.dept_name, 15) ||
            RPAD(v_rec.fee_type, 12) ||
            RPAD(TO_CHAR(v_rec.amount, '99999.99'), 12) ||
            v_rec.days_overdue
        );
        
        v_count := v_count + 1;
        FETCH c_defaulters INTO v_rec;
    END LOOP;
    
    CLOSE c_defaulters;
    
    DBMS_OUTPUT.PUT_LINE('------------------------------------------------------------');
    DBMS_OUTPUT.PUT_LINE('Total Defaulters: ' || v_count);
    DBMS_OUTPUT.PUT_LINE('============================================================');
    
EXCEPTION
    WHEN e_no_defaulters THEN
        DBMS_OUTPUT.PUT_LINE('No fee defaulters found for academic year ' || p_acad_year);
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || SQLERRM);
        IF c_defaulters%ISOPEN THEN
            CLOSE c_defaulters;
        END IF;
END proc_fee_defaulters;
/

-- Test the procedure
-- EXEC proc_fee_defaulters('2025-26');
