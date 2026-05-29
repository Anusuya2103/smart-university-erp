from flask import Blueprint, jsonify, request
from backend.db import execute_query, execute_dml

grievances_bp = Blueprint('grievances', __name__)

@grievances_bp.route('/', methods=['GET'])
def get_all_grievances():
    sql = """
        SELECT g.*, s.first_name||' '||s.last_name AS student_name,
               s.roll_no, d.dept_name,
               f.first_name||' '||f.last_name AS assigned_to_name
        FROM grievances g
        JOIN students s ON g.student_id=s.student_id
        JOIN departments d ON s.dept_id=d.dept_id
        LEFT JOIN faculty f ON g.assigned_to=f.faculty_id
        ORDER BY g.filed_date DESC
    """
    try:
        return jsonify(execute_query(sql))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@grievances_bp.route('/student/<int:student_id>', methods=['GET'])
def get_student_grievances(student_id):
    sql = """
        SELECT g.*, f.first_name||' '||f.last_name AS assigned_to_name
        FROM grievances g
        LEFT JOIN faculty f ON g.assigned_to=f.faculty_id
        WHERE g.student_id=:sid ORDER BY g.filed_date DESC
    """
    try:
        return jsonify(execute_query(sql, {"sid": student_id}))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@grievances_bp.route('/', methods=['POST'])
def file_grievance():
    data = request.get_json()
    sql = """
        INSERT INTO grievances (grievance_id,student_id,category,subject,description,filed_date,assigned_to,status,priority)
        VALUES (seq_grievance_id.NEXTVAL,:student_id,:category,:subject,:description,SYSDATE,:assigned_to,:status,:priority)
    """
    try:
        execute_dml(sql, {
            "student_id": data.get('student_id'),
            "category": data.get('category'),
            "subject": data.get('subject'),
            "description": data.get('description'),
            "assigned_to": data.get('assigned_to', 201),
            "status": 'open',
            "priority": data.get('priority', 'medium')
        })
        return jsonify({"message": "Grievance filed successfully"}), 201
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@grievances_bp.route('/<int:grievance_id>/resolve', methods=['PUT'])
def resolve_grievance(grievance_id):
    data = request.get_json()
    sql = """
        UPDATE grievances SET status='resolved', resolution=:resolution,
        resolved_date=SYSDATE WHERE grievance_id=:gid
    """
    try:
        execute_dml(sql, {"gid": grievance_id, "resolution": data.get('resolution')})
        return jsonify({"message": "Grievance resolved"})
    except Exception as e:
        return jsonify({"error": str(e)}), 500
