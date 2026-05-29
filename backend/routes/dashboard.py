"""
Dashboard API routes
"""
from flask import Blueprint, jsonify
from backend.db import execute_query

dashboard_bp = Blueprint('dashboard', __name__)

@dashboard_bp.route('/summary', methods=['GET'])
def get_summary():
    """Get dashboard summary with counts and department data"""
    try:
        # Get total counts
        total_students = execute_query("SELECT COUNT(*) as count FROM students")
        total_faculty = execute_query("SELECT COUNT(*) as count FROM faculty")
        total_courses = execute_query("SELECT COUNT(*) as count FROM courses")
        
        # Get pending fees count
        pending_fees = execute_query("""
            SELECT COUNT(*) as count FROM fees 
            WHERE status IN ('pending', 'overdue')
        """)
        
        # Get department summary from view
        dept_summary = execute_query("SELECT * FROM vw_dept_summary")
        
        return jsonify({
            "total_students": total_students[0]['count'] if total_students else 0,
            "total_faculty": total_faculty[0]['count'] if total_faculty else 0,
            "total_courses": total_courses[0]['count'] if total_courses else 0,
            "pending_fees": pending_fees[0]['count'] if pending_fees else 0,
            "department_summary": dept_summary
        })
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@dashboard_bp.route('/at-risk', methods=['GET'])
def get_at_risk():
    """Get at-risk students (attendance < 75% OR avg marks < 50)"""
    sql = """
        SELECT 
            s.student_id,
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
        ORDER BY avg_marks ASC, attendance_pct ASC
    """
    try:
        at_risk = execute_query(sql)
        return jsonify(at_risk)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@dashboard_bp.route('/timetable', methods=['GET'])
def get_timetable():
    """Get timetable, optionally filtered by semester"""
    semester = request.args.get('semester')
    if semester:
        sql = """
            SELECT t.slot_id, t.day_of_week, t.start_time, t.end_time,
                   t.room_no, t.semester, t.academic_year,
                   c.course_code, c.course_name, c.credits,
                   f.first_name||' '||f.last_name AS faculty_name,
                   f.designation
            FROM timetable t
            JOIN courses c ON t.course_id = c.course_id
            JOIN faculty f ON t.faculty_id = f.faculty_id
            WHERE t.semester = :semester AND t.academic_year = '2025-26'
            ORDER BY DECODE(t.day_of_week,'Monday',1,'Tuesday',2,'Wednesday',3,'Thursday',4,'Friday',5,6),
                     t.start_time
        """
        params = {"semester": int(semester)}
    else:
        sql = """
            SELECT t.slot_id, t.day_of_week, t.start_time, t.end_time,
                   t.room_no, t.semester, t.academic_year,
                   c.course_code, c.course_name, c.credits,
                   f.first_name||' '||f.last_name AS faculty_name,
                   f.designation
            FROM timetable t
            JOIN courses c ON t.course_id = c.course_id
            JOIN faculty f ON t.faculty_id = f.faculty_id
            WHERE t.academic_year = '2025-26'
            ORDER BY t.semester,
                     DECODE(t.day_of_week,'Monday',1,'Tuesday',2,'Wednesday',3,'Thursday',4,'Friday',5,6),
                     t.start_time
        """
        params = None
    try:
        timetable = execute_query(sql, params)
        return jsonify(timetable)
    except Exception as e:
        return jsonify({"error": str(e)}), 500


@dashboard_bp.route('/db-info', methods=['GET'])
def get_db_info():
    """Get all tables with row counts"""
    try:
        tables = execute_query("""
            SELECT ut.table_name,
                   ut.num_rows,
                   ut.last_analyzed,
                   (SELECT COUNT(*) FROM user_tab_columns utc WHERE utc.table_name=ut.table_name) col_count
            FROM user_tables ut
            ORDER BY ut.table_name
        """)
        # Get actual live counts for key tables
        counts = {}
        key_tables = ['STUDENTS','FACULTY','COURSES','EXAM_RESULTS','FEES','ATTENDANCE',
                      'TIMETABLE','ENROLLMENTS','DEPARTMENTS','CLUBS','CLUB_MEMBERSHIPS',
                      'PLACEMENTS','GRIEVANCES','HOSTEL_ALLOTMENTS','LIBRARY_TRANSACTIONS',
                      'STUDENT_ACHIEVEMENTS','FACULTY_ACHIEVEMENTS','TUTOR_ASSIGNMENTS',
                      'ADMISSION_APPLICATIONS','COUNSELLING_ROUNDS','SEAT_ALLOTMENTS',
                      'STUDENT_TRANSFERS','GATE_REGISTRATIONS','FACULTY_ROLES',
                      'COLLEGE_ADMIN','INTERNAL_MARKS','ARREARS','SCHOLARSHIPS',
                      'NOTIFICATIONS','EVENTS','EVENT_REGISTRATIONS','BUS_ROUTES',
                      'BUS_ALLOCATIONS','FACULTY_SALARY','MEDICAL_RECORDS',
                      'EXAM_SCHEDULE','FACULTY_LEAVE','USER_CREDENTIALS',
                      'GRADUATION_REQUIREMENTS','FACULTY_WORKLOAD','AUDIT_LOG',
                      'AI_RISK_SCORES','DEPT_ACHIEVEMENTS','DOCUMENT_VERIFICATION',
                      'SEAT_MATRIX','ACADEMIC_COUNSELLING']
        for t in key_tables:
            try:
                r = execute_query(f"SELECT COUNT(*) AS cnt FROM {t}")
                counts[t] = r[0]['cnt'] if r else 0
            except:
                counts[t] = 0
        for t in tables:
            t['live_count'] = counts.get(t['table_name'], t.get('num_rows') or 0)
        return jsonify(tables)
    except Exception as e:
        return jsonify({"error": str(e)}), 500


@dashboard_bp.route('/departments', methods=['GET'])
def get_departments():
    """Get all departments"""
    sql = "SELECT * FROM departments ORDER BY dept_name"
    try:
        departments = execute_query(sql)
        return jsonify(departments)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@dashboard_bp.route('/faculty', methods=['GET'])
def get_faculty():
    """Get all faculty"""
    sql = """
        SELECT f.*, d.dept_name 
        FROM faculty f
        LEFT JOIN departments d ON f.dept_id = d.dept_id
        ORDER BY f.last_name
    """
    try:
        faculty = execute_query(sql)
        return jsonify(faculty)
    except Exception as e:
        return jsonify({"error": str(e)}), 500
