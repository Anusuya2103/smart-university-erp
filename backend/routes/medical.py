from flask import Blueprint, jsonify, request
from backend.db import execute_query, execute_dml

medical_bp = Blueprint('medical', __name__)

@medical_bp.route('/student/<int:student_id>', methods=['GET'])
def get_student_medical(student_id):
    try:
        return jsonify(execute_query(
            "SELECT * FROM medical_records WHERE student_id=:sid ORDER BY visit_date DESC",
            {"sid": student_id}
        ))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@medical_bp.route('/all', methods=['GET'])
def get_all_medical():
    try:
        return jsonify(execute_query("""
            SELECT mr.*, s.roll_no, s.first_name||' '||s.last_name AS student_name,
                   d.dept_name
            FROM medical_records mr
            JOIN students s ON mr.student_id=s.student_id
            JOIN departments d ON s.dept_id=d.dept_id
            ORDER BY mr.visit_date DESC
        """))
    except Exception as e:
        return jsonify({"error": str(e)}), 500
