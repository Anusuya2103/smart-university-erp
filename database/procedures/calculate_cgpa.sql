-- ============================================================
-- Procedure: proc_calculate_cgpa
-- Calculates CGPA for a student based on exam results
-- Uses explicit cursor, grade point conversion, and exception handling
-- ============================================================

CREATE OR REPLACE PROCEDURE proc_calculate_cgpa(
    p_student_id IN NUMBER
)
IS
    -- Variables
    v_total_points NUMBER(10, 2) := 0;
    v_total_credits NUMBER(5, 2) := 0;
    v_cgpa NUMBER(4, 2);
    v_grade_point NUMBER(2);
    v_credits NUMBER(2);
    v_student_name VARCHAR2(100);
    
    -- Explicit cursor for final exam results
    CURSOR c_results IS
        SELECT 
            er.marks_obtained,
            er.grade,
            c.credits
        FROM exam_results er
        JOIN courses c ON er.course_id = c.course_id
        WHERE er.student_id = p_student_id
        AND er.exam_type = 'final'
        AND er.grade IS NOT NULL;
    
    -- Custom exception
    e_no_results EXCEPTION;
BEGIN
    -- Get student name
    SELECT first_name || ' ' || last_name
    INTO v_student_name
    FROM students
    WHERE student_id = p_student_id;
    
    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('CGPA Calculation for: ' || v_student_name);
    DBMS_OUTPUT.PUT_LINE('Student ID: ' || p_student_id);
    DBMS_OUTPUT.PUT_LINE('========================================');
    
    -- Open and fetch from cursor
    OPEN c_results;
    FETCH c_results INTO v_grade_point, v_grade_point, v_credits;
    
    -- Check if no results found
    IF c_results%NOTFOUND THEN
        CLOSE c_results;
        RAISE e_no_results;
    END IF;
    
    -- Loop through all results
    WHILE c_results%FOUND LOOP
        -- Convert grade to grade points
        -- O=10, A+=9, A=8, B+=7, B=6, C=5, F=0
        CASE 
            WHEN v_grade_point = 'O' THEN v_grade_point := 10;
            WHEN v_grade_point = 'A+' THEN v_grade_point := 9;
            WHEN v_grade_point = 'A' THEN v_grade_point := 8;
            WHEN v_grade_point = 'B+' THEN v_grade_point := 7;
            WHEN v_grade_point = 'B' THEN v_grade_point := 6;
            WHEN v_grade_point = 'C' THEN v_grade_point := 5;
            WHEN v_grade_point = 'F' THEN v_grade_point := 0;
            ELSE v_grade_point := 0;
        END CASE;
        
        -- Calculate weighted points
        v_total_points := v_total_points + (v_grade_point * v_credits);
        v_total_credits := v_total_credits + v_credits;
        
        DBMS_OUTPUT.PUT_LINE('Grade: ' || v_grade_point || ', Credits: ' || v_credits || ', Points: ' || (v_grade_point * v_credits));
        
        FETCH c_results INTO v_grade_point, v_grade_point, v_credits;
    END LOOP;
    
    CLOSE c_results;
    
    -- Calculate CGPA
    IF v_total_credits > 0 THEN
        v_cgpa := ROUND(v_total_points / v_total_credits, 2);
    ELSE
        v_cgpa := 0;
    END IF;
    
    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('Total Credits: ' || v_total_credits);
    DBMS_OUTPUT.PUT_LINE('CGPA: ' || v_cgpa);
    DBMS_OUTPUT.PUT_LINE('========================================');
    
EXCEPTION
    WHEN e_no_results THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: No final exam results found for this student.');
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: Student not found.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || SQLERRM);
        IF c_results%ISOPEN THEN
            CLOSE c_results;
        END IF;
END proc_calculate_cgpa;
/

-- Test the procedure
-- EXEC proc_calculate_cgpa(1001);
