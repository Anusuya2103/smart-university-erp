from flask import Blueprint, jsonify, request
from backend.db import execute_query, execute_dml

transfers_bp = Blueprint('transfers', __name__)

@transfers_bp.route('/', methods=['GET'])
def get_all_transfers():
    sql = """
        SELECT st.*, s.first_name||' '||s.last_name AS student_name,
               s.roll_no, d.dept_name,
               f.first_name||' '||f.last_name AS approved_by_name
        FROM student_transfers st
        JOIN students s ON st.student_id=s.student_id
        JOIN departments d ON s.dept_id=d.dept_id
        LEFT JOIN faculty f ON st.approved_by=f.faculty_id
        ORDER BY st.transfer_date DESC
    """
    try:
        return jsonify(execute_query(sql))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@transfers_bp.route('/student/<int:student_id>', methods=['GET'])
def get_student_transfer(student_id):
    sql = """
        SELECT st.*, f.first_name||' '||f.last_name AS approved_by_name
        FROM student_transfers st
        LEFT JOIN faculty f ON st.approved_by=f.faculty_id
        WHERE st.student_id=:sid
    """
    try:
        return jsonify(execute_query(sql, {"sid": student_id}))
    except Exception as e:
        return jsonify({"error": str(e)}), 500
