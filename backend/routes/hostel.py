from flask import Blueprint, jsonify, request
from backend.db import execute_query, execute_dml

hostel_bp = Blueprint('hostel', __name__)

@hostel_bp.route('/', methods=['GET'])
def get_all_allotments():
    sql = """
        SELECT h.*, s.first_name||' '||s.last_name AS student_name,
               s.roll_no, d.dept_name
        FROM hostel_allotments h
        JOIN students s ON h.student_id=s.student_id
        JOIN departments d ON s.dept_id=d.dept_id
        WHERE h.status='active'
        ORDER BY h.hostel_name, h.room_no
    """
    try:
        return jsonify(execute_query(sql))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@hostel_bp.route('/student/<int:student_id>', methods=['GET'])
def get_student_hostel(student_id):
    sql = """
        SELECT * FROM hostel_allotments
        WHERE student_id=:sid ORDER BY academic_year DESC
    """
    try:
        return jsonify(execute_query(sql, {"sid": student_id}))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@hostel_bp.route('/summary', methods=['GET'])
def hostel_summary():
    sql = """
        SELECT hostel_name,
               COUNT(*) total_students,
               SUM(CASE WHEN room_type='single' THEN 1 ELSE 0 END) single_rooms,
               SUM(CASE WHEN room_type='double' THEN 1 ELSE 0 END) double_rooms,
               SUM(CASE WHEN room_type='triple' THEN 1 ELSE 0 END) triple_rooms,
               SUM(monthly_fee) total_monthly_revenue
        FROM hostel_allotments WHERE status='active'
        GROUP BY hostel_name ORDER BY hostel_name
    """
    try:
        return jsonify(execute_query(sql))
    except Exception as e:
        return jsonify({"error": str(e)}), 500
