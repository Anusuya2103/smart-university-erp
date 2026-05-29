"""
Admission Counselling Routes - TNEA Tamil Nadu System
Covers: Seat Matrix, Applications, Rounds, Allotments, Document Verification
Also: Academic Counselling (mentoring, backlog, career guidance)
"""
from flask import Blueprint, jsonify, request
from backend.db import execute_query, execute_dml

counselling_bp = Blueprint('counselling', __name__)

# ── ADMISSION COUNSELLING ──────────────────────────────────────────────────

@counselling_bp.route('/seat-matrix', methods=['GET'])
def get_seat_matrix():
    year = request.args.get('year', '2025-26')
    sql = """
        SELECT sm.*, d.dept_name, d.dept_code,
               (sm.govt_seats - NVL((SELECT COUNT(*) FROM seat_allotments sa
                JOIN admission_applications aa ON sa.application_id=aa.application_id
                WHERE aa.allotted_dept=sm.dept_id AND sa.quota_type='govt_tnea'
                AND aa.status='admitted'),0)) govt_available,
               (sm.mgmt_seats - NVL((SELECT COUNT(*) FROM seat_allotments sa
                JOIN admission_applications aa ON sa.application_id=aa.application_id
                WHERE aa.allotted_dept=sm.dept_id AND sa.quota_type='management'
                AND aa.status='admitted'),0)) mgmt_available
        FROM seat_matrix sm JOIN departments d ON sm.dept_id=d.dept_id
        WHERE sm.academic_year=:year ORDER BY d.dept_name
    """
    try:
        return jsonify(execute_query(sql, {"year": year}))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@counselling_bp.route('/rounds', methods=['GET'])
def get_rounds():
    year = request.args.get('year', '2025-26')
    sql = """
        SELECT cr.*,
               (SELECT COUNT(*) FROM seat_allotments sa WHERE sa.round_id=cr.round_id) allotments_count
        FROM counselling_rounds cr
        WHERE cr.academic_year=:year ORDER BY cr.quota_type, cr.round_no
    """
    try:
        return jsonify(execute_query(sql, {"year": year}))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@counselling_bp.route('/applications', methods=['GET'])
def get_applications():
    quota = request.args.get('quota')
    status = request.args.get('status')
    dept_id = request.args.get('dept_id')
    conditions = []
    params = {}
    if quota:
        conditions.append("aa.quota_type=:quota")
        params['quota'] = quota
    if status:
        conditions.append("aa.status=:status")
        params['status'] = status
    if dept_id:
        conditions.append("aa.allotted_dept=:dept_id")
        params['dept_id'] = int(dept_id)
    where = "WHERE " + " AND ".join(conditions) if conditions else ""
    sql = f"""
        SELECT aa.*,
               d1.dept_name AS first_choice_name,
               d2.dept_name AS allotted_dept_name
        FROM admission_applications aa
        LEFT JOIN departments d1 ON aa.first_choice_dept=d1.dept_id
        LEFT JOIN departments d2 ON aa.allotted_dept=d2.dept_id
        {where}
        ORDER BY aa.tnea_rank NULLS LAST, aa.hsc_percentage DESC
    """
    try:
        return jsonify(execute_query(sql, params if params else None))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@counselling_bp.route('/applications/<int:application_id>', methods=['GET'])
def get_application(application_id):
    sql = """
        SELECT aa.*, d1.dept_name first_choice_name, d2.dept_name second_choice_name,
               d3.dept_name third_choice_name, d4.dept_name allotted_dept_name
        FROM admission_applications aa
        LEFT JOIN departments d1 ON aa.first_choice_dept=d1.dept_id
        LEFT JOIN departments d2 ON aa.second_choice_dept=d2.dept_id
        LEFT JOIN departments d3 ON aa.third_choice_dept=d3.dept_id
        LEFT JOIN departments d4 ON aa.allotted_dept=d4.dept_id
        WHERE aa.application_id=:aid
    """
    try:
        rows = execute_query(sql, {"aid": application_id})
        if not rows:
            return jsonify({"error": "Application not found"}), 404
        app = rows[0]
        # Get documents
        docs = execute_query(
            "SELECT * FROM document_verification WHERE application_id=:aid ORDER BY created_at",
            {"aid": application_id}
        )
        app['documents'] = docs
        return jsonify(app)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@counselling_bp.route('/allotments', methods=['GET'])
def get_allotments():
    round_id = request.args.get('round_id')
    quota = request.args.get('quota')
    sql = """
        SELECT sa.*, aa.applicant_name, aa.application_no, aa.community,
               aa.hsc_percentage, aa.tnea_rank, aa.quota_type,
               d.dept_name, cr.round_name
        FROM seat_allotments sa
        JOIN admission_applications aa ON sa.application_id=aa.application_id
        JOIN departments d ON sa.dept_id=d.dept_id
        JOIN counselling_rounds cr ON sa.round_id=cr.round_id
        WHERE (:round_id IS NULL OR sa.round_id=:round_id)
        AND (:quota IS NULL OR sa.quota_type=:quota)
        ORDER BY d.dept_name, aa.tnea_rank NULLS LAST
    """
    try:
        return jsonify(execute_query(sql, {
            "round_id": int(round_id) if round_id else None,
            "quota": quota
        }))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@counselling_bp.route('/summary', methods=['GET'])
def admission_summary():
    year = request.args.get('year', '2025-26')
    sql = """
        SELECT
            COUNT(*) total_applications,
            SUM(CASE WHEN status='admitted' THEN 1 ELSE 0 END) admitted,
            SUM(CASE WHEN quota_type='govt_tnea' THEN 1 ELSE 0 END) govt_quota,
            SUM(CASE WHEN quota_type='management' THEN 1 ELSE 0 END) mgmt_quota,
            SUM(CASE WHEN quota_type='nri' THEN 1 ELSE 0 END) nri_quota,
            SUM(CASE WHEN quota_type='sports' THEN 1 ELSE 0 END) sports_quota,
            SUM(CASE WHEN reservation_category='SC' THEN 1 ELSE 0 END) sc_admitted,
            SUM(CASE WHEN reservation_category='ST' THEN 1 ELSE 0 END) st_admitted,
            SUM(CASE WHEN reservation_category IN ('BC','MBC','BCM') THEN 1 ELSE 0 END) bc_admitted,
            SUM(CASE WHEN reservation_category='OC' THEN 1 ELSE 0 END) oc_admitted,
            ROUND(AVG(hsc_percentage),2) avg_hsc_pct,
            MIN(tnea_rank) best_rank,
            MAX(tnea_rank) last_rank
        FROM admission_applications
        WHERE EXTRACT(YEAR FROM admission_date) IN (2022,2023,2024,2025)
    """
    try:
        rows = execute_query(sql)
        # Dept-wise breakdown
        dept_sql = """
            SELECT d.dept_name, d.dept_code,
                   COUNT(aa.application_id) admitted,
                   SUM(CASE WHEN aa.quota_type='govt_tnea' THEN 1 ELSE 0 END) govt,
                   SUM(CASE WHEN aa.quota_type='management' THEN 1 ELSE 0 END) mgmt,
                   SUM(CASE WHEN aa.quota_type='nri' THEN 1 ELSE 0 END) nri,
                   ROUND(AVG(aa.hsc_percentage),2) avg_pct,
                   MIN(aa.tnea_rank) cutoff_rank
            FROM admission_applications aa
            JOIN departments d ON aa.allotted_dept=d.dept_id
            WHERE aa.status='admitted'
            GROUP BY d.dept_id, d.dept_name, d.dept_code
            ORDER BY d.dept_name
        """
        dept_data = execute_query(dept_sql)
        return jsonify({**rows[0], "dept_breakdown": dept_data})
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@counselling_bp.route('/student/<int:student_id>/admission', methods=['GET'])
def get_student_admission(student_id):
    """Get full admission details for a student"""
    sql = """
        SELECT aa.*, d1.dept_name first_choice_name, d2.dept_name allotted_dept_name,
               cr.round_name, sa.fee_amount, sa.allotment_status
        FROM admission_applications aa
        LEFT JOIN departments d1 ON aa.first_choice_dept=d1.dept_id
        LEFT JOIN departments d2 ON aa.allotted_dept=d2.dept_id
        LEFT JOIN seat_allotments sa ON sa.application_id=aa.application_id
        LEFT JOIN counselling_rounds cr ON sa.round_id=cr.round_id
        WHERE aa.student_id=:sid
    """
    try:
        rows = execute_query(sql, {"sid": student_id})
        if not rows:
            return jsonify({"error": "No admission record found"}), 404
        app = rows[0]
        docs = execute_query(
            "SELECT * FROM document_verification WHERE application_id=:aid",
            {"aid": app['application_id']}
        )
        app['documents'] = docs
        return jsonify(app)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

# ── ACADEMIC COUNSELLING ───────────────────────────────────────────────────

@counselling_bp.route('/academic/all', methods=['GET'])
def get_all_academic():
    sql = """
        SELECT ac.*, f.first_name||' '||f.last_name AS counsellor_name,
               s.first_name||' '||s.last_name AS student_name,
               s.roll_no, d.dept_name
        FROM academic_counselling ac
        JOIN faculty f ON ac.counsellor_id=f.faculty_id
        JOIN students s ON ac.student_id=s.student_id
        JOIN departments d ON s.dept_id=d.dept_id
        ORDER BY ac.session_date DESC
    """
    try:
        return jsonify(execute_query(sql))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@counselling_bp.route('/academic/student/<int:student_id>', methods=['GET'])
def get_student_academic(student_id):
    sql = """
        SELECT ac.*, f.first_name||' '||f.last_name AS counsellor_name
        FROM academic_counselling ac
        JOIN faculty f ON ac.counsellor_id=f.faculty_id
        WHERE ac.student_id=:sid ORDER BY ac.session_date DESC
    """
    try:
        return jsonify(execute_query(sql, {"sid": student_id}))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@counselling_bp.route('/academic', methods=['POST'])
def add_academic_session():
    data = request.get_json()
    sql = """
        INSERT INTO academic_counselling
        (session_id,student_id,counsellor_id,session_date,session_type,concern,
         action_taken,follow_up_date,parent_informed,status)
        VALUES (seq_session_id.NEXTVAL,:student_id,:counsellor_id,
                TO_DATE(:session_date,'YYYY-MM-DD'),:session_type,:concern,
                :action_taken,TO_DATE(:follow_up_date,'YYYY-MM-DD'),:parent_informed,:status)
    """
    try:
        execute_dml(sql, {
            "student_id": data.get('student_id'),
            "counsellor_id": data.get('counsellor_id', 201),
            "session_date": data.get('session_date'),
            "session_type": data.get('session_type'),
            "concern": data.get('concern'),
            "action_taken": data.get('action_taken'),
            "follow_up_date": data.get('follow_up_date'),
            "parent_informed": 1 if data.get('parent_informed') else 0,
            "status": data.get('status', 'open')
        })
        return jsonify({"message": "Academic counselling session recorded"}), 201
    except Exception as e:
        return jsonify({"error": str(e)}), 500
