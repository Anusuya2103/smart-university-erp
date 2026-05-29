"""
Hierarchy Routes - Faculty roles, tutor assignments,
college admin, achievements, GATE, workload
"""
from flask import Blueprint, jsonify, request
from backend.db import execute_query, execute_dml

hierarchy_bp = Blueprint('hierarchy', __name__)

# ── COLLEGE ADMIN ──────────────────────────────────────────────────────────

@hierarchy_bp.route('/admin', methods=['GET'])
def get_college_admin():
    try:
        return jsonify(execute_query(
            "SELECT * FROM college_admin WHERE is_active=1 ORDER BY admin_id"
        ))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

# ── FACULTY ROLES ──────────────────────────────────────────────────────────

@hierarchy_bp.route('/faculty-roles', methods=['GET'])
def get_faculty_roles():
    dept_id = request.args.get('dept_id')
    role_type = request.args.get('role_type')
    sql = """
        SELECT fr.*, f.first_name||' '||f.last_name AS faculty_name,
               f.designation, f.email, d.dept_name
        FROM faculty_roles fr
        JOIN faculty f ON fr.faculty_id=f.faculty_id
        LEFT JOIN departments d ON fr.dept_id=d.dept_id
        WHERE fr.is_active=1
        {dept_filter} {role_filter}
        ORDER BY fr.dept_id NULLS LAST, fr.role_type
    """.format(
        dept_filter="AND fr.dept_id=:dept_id" if dept_id else "",
        role_filter="AND fr.role_type=:role_type" if role_type else ""
    )
    params = {}
    if dept_id: params['dept_id'] = int(dept_id)
    if role_type: params['role_type'] = role_type
    try:
        return jsonify(execute_query(sql, params if params else None))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@hierarchy_bp.route('/faculty/<int:faculty_id>/roles', methods=['GET'])
def get_faculty_own_roles(faculty_id):
    try:
        return jsonify(execute_query(
            "SELECT * FROM faculty_roles WHERE faculty_id=:fid AND is_active=1",
            {"fid": faculty_id}
        ))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

# ── TUTOR ASSIGNMENTS ──────────────────────────────────────────────────────

@hierarchy_bp.route('/tutor/<int:faculty_id>/students', methods=['GET'])
def get_tutor_students(faculty_id):
    """Get all students assigned to a tutor with their academic summary"""
    try:
        rows = execute_query("""
            SELECT ta.*, s.roll_no, s.first_name||' '||s.last_name AS student_name,
                   s.semester, s.status AS student_status, d.dept_name,
                   cgpa.cgpa, cgpa.active_arrears, cgpa.credits_earned,
                   (SELECT ROUND(SUM(CASE WHEN a.is_present=1 THEN 1 ELSE 0 END)*100.0/NULLIF(COUNT(*),0),1)
                    FROM attendance a WHERE a.student_id=s.student_id) att_pct,
                   (SELECT COUNT(*) FROM fees f WHERE f.student_id=s.student_id
                    AND f.status IN ('pending','overdue') AND f.due_date < SYSDATE) overdue_fees
            FROM tutor_assignments ta
            JOIN students s ON ta.student_id=s.student_id
            JOIN departments d ON s.dept_id=d.dept_id
            LEFT JOIN vw_student_cgpa cgpa ON cgpa.student_id=s.student_id
            WHERE ta.tutor_id=:fid AND ta.is_active=1
            ORDER BY s.roll_no
        """, {"fid": faculty_id})
        return jsonify(rows)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@hierarchy_bp.route('/student/<int:student_id>/tutor', methods=['GET'])
def get_student_tutor(student_id):
    try:
        rows = execute_query("""
            SELECT ta.*, f.first_name||' '||f.last_name AS tutor_name,
                   f.email, f.phone, f.designation
            FROM tutor_assignments ta
            JOIN faculty f ON ta.tutor_id=f.faculty_id
            WHERE ta.student_id=:sid AND ta.is_active=1
        """, {"sid": student_id})
        return jsonify(rows[0] if rows else {})
    except Exception as e:
        return jsonify({"error": str(e)}), 500

# ── ACHIEVEMENTS ───────────────────────────────────────────────────────────

@hierarchy_bp.route('/achievements/student/<int:student_id>', methods=['GET'])
def get_student_achievements(student_id):
    try:
        return jsonify(execute_query("""
            SELECT sa.*, f.first_name||' '||f.last_name AS verified_by_name
            FROM student_achievements sa
            LEFT JOIN faculty f ON sa.verified_by=f.faculty_id
            WHERE sa.student_id=:sid ORDER BY sa.achievement_date DESC
        """, {"sid": student_id}))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@hierarchy_bp.route('/achievements/students/all', methods=['GET'])
def get_all_student_achievements():
    category = request.args.get('category')
    sql = """
        SELECT sa.*, s.roll_no, s.first_name||' '||s.last_name AS student_name,
               d.dept_name, s.semester,
               f.first_name||' '||f.last_name AS verified_by_name
        FROM student_achievements sa
        JOIN students s ON sa.student_id=s.student_id
        JOIN departments d ON s.dept_id=d.dept_id
        LEFT JOIN faculty f ON sa.verified_by=f.faculty_id
        {where}
        ORDER BY sa.achievement_date DESC
    """.format(where="WHERE sa.category=:cat" if category else "")
    try:
        return jsonify(execute_query(sql, {"cat": category} if category else None))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@hierarchy_bp.route('/achievements/faculty/all', methods=['GET'])
def get_all_faculty_achievements():
    try:
        return jsonify(execute_query("""
            SELECT fa.*, f.first_name||' '||f.last_name AS faculty_name,
                   d.dept_name, f.designation
            FROM faculty_achievements fa
            JOIN faculty f ON fa.faculty_id=f.faculty_id
            JOIN departments d ON f.dept_id=d.dept_id
            ORDER BY fa.achievement_date DESC
        """))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@hierarchy_bp.route('/achievements/dept/all', methods=['GET'])
def get_dept_achievements():
    try:
        return jsonify(execute_query("""
            SELECT da.*, d.dept_name, d.dept_code
            FROM dept_achievements da
            JOIN departments d ON da.dept_id=d.dept_id
            ORDER BY da.achievement_date DESC
        """))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@hierarchy_bp.route('/achievements/summary', methods=['GET'])
def achievements_summary():
    try:
        student = execute_query("""
            SELECT category, COUNT(*) cnt,
                   SUM(CASE WHEN achievement_level='international' THEN 1 ELSE 0 END) intl,
                   SUM(CASE WHEN achievement_level='national' THEN 1 ELSE 0 END) natl,
                   SUM(NVL(award_amount,0)) total_prize
            FROM student_achievements
            GROUP BY category ORDER BY cnt DESC
        """)
        faculty = execute_query("""
            SELECT category, COUNT(*) cnt,
                   SUM(NVL(funding_amount,0)) total_funding
            FROM faculty_achievements
            GROUP BY category ORDER BY cnt DESC
        """)
        return jsonify({"student_achievements": student, "faculty_achievements": faculty})
    except Exception as e:
        return jsonify({"error": str(e)}), 500

# ── GATE ───────────────────────────────────────────────────────────────────

@hierarchy_bp.route('/gate/all', methods=['GET'])
def get_gate_all():
    try:
        return jsonify(execute_query("""
            SELECT gr.*, s.roll_no, s.first_name||' '||s.last_name AS student_name,
                   d.dept_name, s.semester
            FROM gate_registrations gr
            JOIN students s ON gr.student_id=s.student_id
            JOIN departments d ON s.dept_id=d.dept_id
            ORDER BY gr.exam_year DESC, gr.gate_rank NULLS LAST
        """))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@hierarchy_bp.route('/gate/student/<int:student_id>', methods=['GET'])
def get_student_gate(student_id):
    try:
        return jsonify(execute_query(
            "SELECT * FROM gate_registrations WHERE student_id=:sid ORDER BY exam_year DESC",
            {"sid": student_id}
        ))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

# ── WORKLOAD ───────────────────────────────────────────────────────────────

@hierarchy_bp.route('/workload/<int:faculty_id>', methods=['GET'])
def get_faculty_workload(faculty_id):
    try:
        rows = execute_query("""
            SELECT fw.*, c.course_code, c.course_name, c.credits,
                   c.semester AS course_semester
            FROM faculty_workload fw
            JOIN courses c ON fw.course_id=c.course_id
            WHERE fw.faculty_id=:fid AND fw.academic_year='2025-26'
            ORDER BY fw.semester, c.course_code
        """, {"fid": faculty_id})
        total_hours = sum(r.get('hours_per_week') or 0 for r in rows)
        return jsonify({"subjects": rows, "total_hours_per_week": total_hours})
    except Exception as e:
        return jsonify({"error": str(e)}), 500

# ── DEPT HIERARCHY VIEW ────────────────────────────────────────────────────

@hierarchy_bp.route('/dept/<int:dept_id>/hierarchy', methods=['GET'])
def get_dept_hierarchy(dept_id):
    """Full department hierarchy — HOD, class incharges, tutors, their students"""
    try:
        hod = execute_query("""
            SELECT f.faculty_id, f.first_name||' '||f.last_name AS name,
                   f.designation, f.email, fr.role_type
            FROM faculty_roles fr JOIN faculty f ON fr.faculty_id=f.faculty_id
            WHERE fr.dept_id=:did AND fr.role_type='hod' AND fr.is_active=1
        """, {"did": dept_id})

        class_incharges = execute_query("""
            SELECT f.faculty_id, f.first_name||' '||f.last_name AS name,
                   f.designation, fr.year_or_class,
                   (SELECT COUNT(*) FROM students s WHERE s.dept_id=:did
                    AND s.semester IN (
                        CASE fr.year_or_class WHEN '1st Year' THEN 1 ELSE
                        CASE fr.year_or_class WHEN '2nd Year' THEN 3 ELSE
                        CASE fr.year_or_class WHEN '3rd Year' THEN 5 ELSE 7 END END END,
                        CASE fr.year_or_class WHEN '1st Year' THEN 2 ELSE
                        CASE fr.year_or_class WHEN '2nd Year' THEN 4 ELSE
                        CASE fr.year_or_class WHEN '3rd Year' THEN 6 ELSE 8 END END END
                    )) student_count
            FROM faculty_roles fr JOIN faculty f ON fr.faculty_id=f.faculty_id
            WHERE fr.dept_id=:did AND fr.role_type='class_incharge' AND fr.is_active=1
        """, {"did": dept_id})

        tutors = execute_query("""
            SELECT f.faculty_id, f.first_name||' '||f.last_name AS name,
                   fr.year_or_class AS batch,
                   COUNT(ta.student_id) AS mentee_count
            FROM faculty_roles fr
            JOIN faculty f ON fr.faculty_id=f.faculty_id
            LEFT JOIN tutor_assignments ta ON ta.tutor_id=f.faculty_id AND ta.is_active=1
            WHERE fr.dept_id=:did AND fr.role_type='tutor' AND fr.is_active=1
            GROUP BY f.faculty_id, f.first_name, f.last_name, fr.year_or_class
        """, {"did": dept_id})

        return jsonify({
            "hod": hod[0] if hod else None,
            "class_incharges": class_incharges,
            "tutors": tutors
        })
    except Exception as e:
        return jsonify({"error": str(e)}), 500
