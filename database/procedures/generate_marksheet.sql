-- ============================================================
-- Procedure: proc_generate_marksheet
-- Generates formatted marksheet for a student for a given semester
-- ============================================================

CREATE OR REPLACE PROCEDURE proc_generate_marksheet(
    p_student_id IN NUMBER,
    p_semester IN NUMBER,
    p_acad_year IN VARCHAR2
)
IS
    -- Variables
    v_student_name VARCHAR2(100);
    v_roll_no VARCHAR2(20);
    v_dept_name VARCHAR2(100);
    v_total_marks NUMBER(6, 2);
    v_max_marks NUMBER(6, 2);
    v_percentage NUMBER(5, 2);
    v_has_fail BOOLEAN := FALSE;
    v_has_pass BOOLEAN := FALSE;
    v_result_status VARCHAR2(10);
    
    -- Cursor for exam results
    CURSOR c_marksheet IS
        SELECT 
            c.course_code,
            c.course_name,
            c.credits,
            er.marks_obtained,
            er.max_marks,
            er.grade,
            er.exam_type
        FROM exam_results er
        JOIN courses c ON er.course_id = c.course_id
        WHERE er.student_id = p_student_id
        AND er.semester = p_semester
        AND er.academic_year = p_acad_year
        ORDER BY c.course_code;
        
    -- Record type for cursor
    v_record c_marksheet%ROWTYPE;
    
    e_no_results EXCEPTION;
BEGIN
    -- Get student details
    SELECT s.first_name || ' ' || s.last_name, s.roll_no, d.dept_name
    INTO v_student_name, v_roll_no, v_dept_name
    FROM students s
    JOIN departments d ON s.dept_id = d.dept_id
    WHERE s.student_id = p_student_id;
    
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('                    MARKSHEET');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('Student Name: ' || v_student_name);
    DBMS_OUTPUT.PUT_LINE('Roll Number:  ' || v_roll_no);
    DBMS_OUTPUT.PUT_LINE('Department:   ' || v_dept_name);
    DBMS_OUTPUT.PUT_LINE('Semester:     ' || p_semester);
    DBMS_OUTPUT.PUT_LINE('Academic Year:' || p_acad_year);
    DBMS_OUTPUT.PUT_LINE('------------------------------------------------------------');
    DBMS_OUTPUT.PUT_LINE(RPAD('Course Code', 12) || RPAD('Course Name', 25) || 
                        RPAD('Credits', 8) || RPAD('Marks', 10) || 
                        RPAD('Max Marks', 10) || 'Grade');
    DBMS_OUTPUT.PUT_LINE('------------------------------------------------------------');
    
    -- Initialize totals
    v_total_marks := 0;
    v_max_marks := 0;
    
    -- Open cursor
    OPEN c_marksheet;
    FETCH c_marksheet INTO v_record;
    
    IF c_marksheet%NOTFOUND THEN
        CLOSE c_marksheet;
        RAISE e_no_results;
    END IF;
    
    -- Loop through results
    WHILE c_marksheet%FOUND LOOP
        DBMS_OUTPUT.PUT_LINE(
            RPAD(v_record.course_code, 12) ||
            RPAD(v_record.course_name, 25) ||
            RPAD(v_record.credits, 8) ||
            RPAD(v_record.marks_obtained, 10) ||
            RPAD(v_record.max_marks, 10) ||
            v_record.grade
        );
        
        -- Accumulate totals
        v_total_marks := v_total_marks + v_record.marks_obtained;
        v_max_marks := v_max_marks + v_record.max_marks;
        
        -- Check for pass/fail
        IF v_record.grade = 'F' THEN
            v_has_fail := TRUE;
        ELSE
            v_has_pass := TRUE;
        END IF;
        
        FETCH c_marksheet INTO v_record;
    END LOOP;
    
    CLOSE c_marksheet;
    
    -- Calculate percentage
    IF v_max_marks > 0 THEN
        v_percentage := ROUND((v_total_marks / v_max_marks) * 100, 2);
    ELSE
        v_percentage := 0;
    END IF;
    
    -- Determine result status
    IF v_has_fail THEN
        v_result_status := 'FAIL';
    ELSE
        v_result_status := 'PASS';
    END IF;
    
    DBMS_OUTPUT.PUT_LINE('------------------------------------------------------------');
    DBMS_OUTPUT.PUT_LINE('Total Marks:  ' || v_total_marks || ' / ' || v_max_marks);
    DBMS_OUTPUT.PUT_LINE('Percentage:   ' || v_percentage || '%');
    DBMS_OUTPUT.PUT_LINE('Result:       ' || v_result_status);
    DBMS_OUTPUT.PUT_LINE('============================================================');
    
EXCEPTION
    WHEN e_no_results THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: No exam results found for this student in the specified semester/year.');
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: Student not found.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || SQLERRM);
        IF c_marksheet%ISOPEN THEN
            CLOSE c_marksheet;
        END IF;
END proc_generate_marksheet;
/

-- Test the procedure
-- EXEC proc_generate_marksheet(1001, 1, '2025-26');
