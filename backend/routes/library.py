from flask import Blueprint, jsonify, request
from backend.db import execute_query, execute_dml

library_bp = Blueprint('library', __name__)

@library_bp.route('/student/<int:student_id>', methods=['GET'])
def get_student_books(student_id):
    sql = """
        SELECT * FROM library_transactions
        WHERE student_id=:sid ORDER BY issue_date DESC
    """
    try:
        return jsonify(execute_query(sql, {"sid": student_id}))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@library_bp.route('/overdue', methods=['GET'])
def get_overdue():
    sql = """
        SELECT lt.*, s.first_name||' '||s.last_name AS student_name,
               s.roll_no, d.dept_name,
               TRUNC(SYSDATE - lt.due_date) days_overdue
        FROM library_transactions lt
        JOIN students s ON lt.student_id=s.student_id
        JOIN departments d ON s.dept_id=d.dept_id
        WHERE lt.status IN ('overdue','issued') AND lt.due_date < SYSDATE
        ORDER BY days_overdue DESC
    """
    try:
        return jsonify(execute_query(sql))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@library_bp.route('/all', methods=['GET'])
def get_all():
    sql = """
        SELECT lt.*, s.first_name||' '||s.last_name AS student_name, s.roll_no
        FROM library_transactions lt
        JOIN students s ON lt.student_id=s.student_id
        ORDER BY lt.issue_date DESC
    """
    try:
        return jsonify(execute_query(sql))
    except Exception as e:
        return jsonify({"error": str(e)}), 500
