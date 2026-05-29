"""
Academic Progress Routes
CGPA, Sem-wise marks, Credits, Arrears, Clubs, Internal Marks
"""
from flask import Blueprint, jsonify, request
from backend.db import execute_query, execute_dml

academics_bp = Blueprint('academics', __name__)

@academics_bp.route('/cgpa/<int:student_id>', methods=['GET'])
def get_cgpa(student_id):
    try:
        rows = execute_query(
            "SELECT * FROM vw_student_cgpa WHERE student_id=:sid",
            {"sid": student_id}
        )
        if not rows:
            return jsonify({"error": "Student not found"}), 404
        data = rows[0]
        # Get graduation requirement
        req = execute_query("""
            SELECT gr.* FROM graduation_requirements gr
            JOIN students s ON s.dept_id=gr.dept_id
            WHERE s.student_id=:sid AND gr.regulation_year='R2021'
        """, {"sid": student_id})
        if req:
            data['required_credits'] = req[0]['total_credits']
            data['credits_remaining'] = req[0]['total_credits'] - (data.get('credits_earned') or 0)
            data['graduation_eligible'] = (
                (data.get('active_arrears') or 0) == 0 and
                (data.get('credits_earned') or 0) >= req[0]['total_credits'] and
                (data.get('cgpa') or 0) >= req[0]['min_cgpa']
            )
        return jsonify(data)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@academics_bp.route('/sem-performance/<int:student_id>', methods=['GET'])
def get_sem_performance(student_id):
    try:
        rows = execute_query("""
            SELECT sp.*, s.roll_no
            FROM vw_sem_performance sp
            JOIN students s ON sp.student_id=s.student_id
            WHERE sp.student_id=:sid
            ORDER BY sp.semester
        """, {"sid": student_id})
        return jsonify(rows)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@academics_bp.route('/internal-marks/<int:student_id>', methods=['GET'])
def get_internal_marks(student_id):
    semester = request.args.get('semester')
    sql = """
        SELECT im.*, c.course_code, c.course_name, c.credits,
               f.first_name||' '||f.last_name AS entered_by_name
        FROM internal_marks im
        JOIN courses c ON im.course_id=c.course_id
        LEFT JOIN faculty f ON im.entered_by=f.faculty_id
        WHERE im.student_id=:sid
        {sem_filter}
        ORDER BY im.semester, c.course_code
    """.format(sem_filter="AND im.semester=:sem" if semester else "")
    params = {"sid": student_id}
    if semester:
        params["sem"] = int(semester)
    try:
        return jsonify(execute_query(sql, params))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@academics_bp.route('/arrears/<int:student_id>', methods=['GET'])
def get_arrears(student_id):
    try:
        rows = execute_query("""
            SELECT a.*, c.course_code, c.course_name, c.credits
            FROM arrears a JOIN courses c ON a.course_id=c.course_id
            WHERE a.student_id=:sid ORDER BY a.cleared, a.failed_semester
        """, {"sid": student_id})
        return jsonify(rows)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@academics_bp.route('/full-transcript/<int:student_id>', methods=['GET'])
def get_full_transcript(student_id):
    """Complete academic transcript with internal + external marks per subject per sem"""
    try:
        results = execute_query("""
            SELECT er.semester, er.academic_year, c.course_code, c.course_name,
                   c.credits, c.course_type,
                   im.cia1_marks, im.cia2_marks, im.cia3_marks,
                   im.assignment_marks, im.internal_total,
                   er.marks_obtained AS external_marks, er.max_marks,
                   ROUND(NVL(im.internal_total,0) + er.marks_obtained * 0.7, 2) AS total_marks,
                   er.grade,
                   CASE er.grade WHEN 'O' THEN 10 WHEN 'A+' THEN 9 WHEN 'A' THEN 8
                       WHEN 'B+' THEN 7 WHEN 'B' THEN 6 WHEN 'C' THEN 5 ELSE 0 END AS grade_point,
                   CASE WHEN er.grade='F' THEN 'FAIL' ELSE 'PASS' END AS result
            FROM exam_results er
            JOIN courses c ON er.course_id=c.course_id
            LEFT JOIN internal_marks im ON im.student_id=er.student_id
                AND im.course_id=er.course_id AND im.semester=er.semester
            WHERE er.student_id=:sid AND er.exam_type='final'
            ORDER BY er.semester, c.course_code
        """, {"sid": student_id})

        # Group by semester
        semesters = {}
        for r in results:
            sem = r['semester']
            if sem not in semesters:
                semesters[sem] = {
                    'semester': sem,
                    'academic_year': r['academic_year'],
                    'subjects': [],
                    'sgpa': 0,
                    'credits_earned': 0,
                    'total_credits': 0
                }
            semesters[sem]['subjects'].append(r)

        # Calculate SGPA per sem
        for sem, data in semesters.items():
            total_gp = sum((s.get('grade_point') or 0) * (s.get('credits') or 0) for s in data['subjects'])
            total_cr = sum(s.get('credits') or 0 for s in data['subjects'])
            earned_cr = sum((s.get('credits') or 0) for s in data['subjects'] if s.get('result') == 'PASS')
            data['sgpa'] = round(total_gp / total_cr, 2) if total_cr > 0 else 0
            data['credits_earned'] = earned_cr
            data['total_credits'] = total_cr

        return jsonify(list(semesters.values()))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

# ── CLUBS ──────────────────────────────────────────────────────────────────

@academics_bp.route('/clubs', methods=['GET'])
def get_all_clubs():
    try:
        rows = execute_query("""
            SELECT cl.*, f.first_name||' '||f.last_name AS coordinator_name,
                   (SELECT COUNT(*) FROM club_memberships cm
                    WHERE cm.club_id=cl.club_id AND cm.is_active=1) member_count
            FROM clubs cl LEFT JOIN faculty f ON cl.coordinator_id=f.faculty_id
            WHERE cl.is_active=1 ORDER BY cl.club_type, cl.club_name
        """)
        return jsonify(rows)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@academics_bp.route('/clubs/<int:student_id>', methods=['GET'])
def get_student_clubs(student_id):
    try:
        rows = execute_query("""
            SELECT cm.*, cl.club_name, cl.club_type, cl.description,
                   cl.meeting_schedule,
                   f.first_name||' '||f.last_name AS coordinator_name
            FROM club_memberships cm
            JOIN clubs cl ON cm.club_id=cl.club_id
            LEFT JOIN faculty f ON cl.coordinator_id=f.faculty_id
            WHERE cm.student_id=:sid AND cm.is_active=1
            ORDER BY cl.club_type, cl.club_name
        """, {"sid": student_id})
        return jsonify(rows)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@academics_bp.route('/clubs/<int:club_id>/members', methods=['GET'])
def get_club_members(club_id):
    try:
        rows = execute_query("""
            SELECT cm.*, s.roll_no, s.first_name||' '||s.last_name AS student_name,
                   d.dept_name, s.semester
            FROM club_memberships cm
            JOIN students s ON cm.student_id=s.student_id
            JOIN departments d ON s.dept_id=d.dept_id
            WHERE cm.club_id=:cid AND cm.is_active=1
            ORDER BY DECODE(cm.role,'president',1,'chairperson',1,'secretary',2,'treasurer',3,'member',4,5), s.roll_no
        """, {"cid": club_id})
        return jsonify(rows)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@academics_bp.route('/clubs/join', methods=['POST'])
def join_club():
    data = request.get_json()
    existing = execute_query(
        "SELECT membership_id FROM club_memberships WHERE club_id=:cid AND student_id=:sid AND academic_year=:yr",
        {"cid": data.get('club_id'), "sid": data.get('student_id'), "yr": data.get('academic_year', '2025-26')}
    )
    if existing:
        return jsonify({"error": "Already a member of this club"}), 400
    try:
        execute_dml("""
            INSERT INTO club_memberships (membership_id,club_id,student_id,role,joined_date,academic_year,is_active)
            VALUES (seq_member_id.NEXTVAL,:club_id,:student_id,'member',SYSDATE,:academic_year,1)
        """, {
            "club_id": data.get('club_id'),
            "student_id": data.get('student_id'),
            "academic_year": data.get('academic_year', '2025-26')
        })
        return jsonify({"message": "Successfully joined the club"}), 201
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@academics_bp.route('/graduation-status/<int:student_id>', methods=['GET'])
def graduation_status(student_id):
    """Full graduation eligibility check"""
    try:
        cgpa_data = execute_query("SELECT * FROM vw_student_cgpa WHERE student_id=:sid", {"sid": student_id})
        if not cgpa_data:
            return jsonify({"error": "Student not found"}), 404
        c = cgpa_data[0]

        req = execute_query("""
            SELECT gr.* FROM graduation_requirements gr
            JOIN students s ON s.dept_id=gr.dept_id
            WHERE s.student_id=:sid AND gr.regulation_year='R2021'
        """, {"sid": student_id})

        fees_due = execute_query("""
            SELECT COUNT(*) AS cnt FROM fees
            WHERE student_id=:sid AND status IN ('pending','overdue') AND due_date < SYSDATE
        """, {"sid": student_id})

        lib_due = execute_query("""
            SELECT COUNT(*) AS cnt FROM library_transactions
            WHERE student_id=:sid AND status IN ('issued','overdue') AND due_date < SYSDATE
        """, {"sid": student_id})

        r = req[0] if req else {}
        checks = {
            "credits_cleared": (c.get('credits_earned') or 0) >= (r.get('total_credits') or 160),
            "no_active_arrears": (c.get('active_arrears') or 0) == 0,
            "cgpa_above_minimum": (c.get('cgpa') or 0) >= (r.get('min_cgpa') or 5.0),
            "fees_cleared": (fees_due[0]['cnt'] if fees_due else 0) == 0,
            "library_cleared": (lib_due[0]['cnt'] if lib_due else 0) == 0,
        }
        eligible = all(checks.values())
        return jsonify({
            "student_id": student_id,
            "roll_no": c.get('roll_no'),
            "cgpa": c.get('cgpa'),
            "credits_earned": c.get('credits_earned') or 0,
            "required_credits": r.get('total_credits') or 160,
            "active_arrears": c.get('active_arrears') or 0,
            "graduation_eligible": eligible,
            "checks": checks
        })
    except Exception as e:
        return jsonify({"error": str(e)}), 500
