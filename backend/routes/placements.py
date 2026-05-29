from flask import Blueprint, jsonify
from backend.db import execute_query

placements_bp = Blueprint('placements', __name__)

@placements_bp.route('/', methods=['GET'])
def get_all_placements():
    sql = """
        SELECT p.*, s.first_name||' '||s.last_name AS student_name,
               s.roll_no, d.dept_name, s.semester
        FROM placements p
        JOIN students s ON p.student_id=s.student_id
        JOIN departments d ON s.dept_id=d.dept_id
        ORDER BY p.package_lpa DESC
    """
    try:
        return jsonify(execute_query(sql))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@placements_bp.route('/student/<int:student_id>', methods=['GET'])
def get_student_placements(student_id):
    sql = "SELECT * FROM placements WHERE student_id=:sid ORDER BY placement_date DESC"
    try:
        return jsonify(execute_query(sql, {"sid": student_id}))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@placements_bp.route('/summary', methods=['GET'])
def placement_summary():
    sql = """
        SELECT d.dept_name,
               COUNT(CASE WHEN p.placement_type='campus' THEN 1 END) campus_placed,
               COUNT(CASE WHEN p.placement_type='internship' THEN 1 END) internships,
               ROUND(AVG(CASE WHEN p.placement_type='campus' THEN p.package_lpa END),2) avg_package,
               MAX(CASE WHEN p.placement_type='campus' THEN p.package_lpa END) highest_package
        FROM departments d
        LEFT JOIN students s ON d.dept_id=s.dept_id
        LEFT JOIN placements p ON s.student_id=p.student_id
        GROUP BY d.dept_id, d.dept_name ORDER BY avg_package DESC NULLS LAST
    """
    try:
        return jsonify(execute_query(sql))
    except Exception as e:
        return jsonify({"error": str(e)}), 500
