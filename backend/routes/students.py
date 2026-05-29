"""
Students API routes
"""
from flask import Blueprint, jsonify, request
from backend.db import execute_query, execute_dml, get_next_id

students_bp = Blueprint('students', __name__)

@students_bp.route('/', methods=['GET'])
def get_all_students():
    """Get all students joined with department name"""
    sql = """
        SELECT s.*, d.dept_name, d.dept_code
        FROM students s
        LEFT JOIN departments d ON s.dept_id = d.dept_id
        ORDER BY s.roll_no
    """
    try:
        students = execute_query(sql)
        return jsonify(students)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@students_bp.route('/<int:student_id>', methods=['GET'])
def get_student(student_id):
    """Get single student detail"""
    sql = """
        SELECT s.*, d.dept_name, d.dept_code
        FROM students s
        LEFT JOIN departments d ON s.dept_id = d.dept_id
        WHERE s.student_id = :student_id
    """
    try:
        students = execute_query(sql, {"student_id": student_id})
        if students:
            return jsonify(students[0])
        else:
            return jsonify({"error": "Student not found"}), 404
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@students_bp.route('/<int:student_id>/report', methods=['GET'])
def get_student_report(student_id):
    """Get student report card from view"""
    sql = """
        SELECT * FROM vw_student_report_card
        WHERE student_id = :student_id
        ORDER BY semester, course_code
    """
    try:
        report = execute_query(sql, {"student_id": student_id})
        return jsonify(report)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@students_bp.route('/', methods=['POST'])
def add_student():
    """Add a new student"""
    data = request.get_json()
    
    # Get next student ID from sequence
    student_id = get_next_id('seq_student_id')
    
    sql = """
        INSERT INTO students (
            student_id, roll_no, first_name, last_name, dob, gender,
            email, phone, dept_id, semester, year_of_join, status
        ) VALUES (
            :student_id, :roll_no, :first_name, :last_name, TO_DATE(:dob, 'YYYY-MM-DD'),
            :gender, :email, :phone, :dept_id, :semester, :year_of_join, :status
        )
    """
    try:
        params = {
            "student_id": student_id,
            "roll_no": data.get('roll_no'),
            "first_name": data.get('first_name'),
            "last_name": data.get('last_name'),
            "dob": data.get('dob'),
            "gender": data.get('gender'),
            "email": data.get('email'),
            "phone": data.get('phone'),
            "dept_id": data.get('dept_id'),
            "semester": data.get('semester'),
            "year_of_join": data.get('year_of_join'),
            "status": data.get('status', 'active')
        }
        execute_dml(sql, params)
        return jsonify({"message": "Student added successfully", "student_id": student_id}), 201
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@students_bp.route('/<int:student_id>', methods=['PUT'])
def update_student(student_id):
    """Update student details"""
    data = request.get_json()
    
    sql = """
        UPDATE students SET
            first_name = :first_name,
            last_name = :last_name,
            email = :email,
            phone = :phone,
            semester = :semester,
            status = :status
        WHERE student_id = :student_id
    """
    try:
        params = {
            "student_id": student_id,
            "first_name": data.get('first_name'),
            "last_name": data.get('last_name'),
            "email": data.get('email'),
            "phone": data.get('phone'),
            "semester": data.get('semester'),
            "status": data.get('status')
        }
        rows = execute_dml(sql, params)
        if rows > 0:
            return jsonify({"message": "Student updated successfully"})
        else:
            return jsonify({"error": "Student not found"}), 404
    except Exception as e:
        return jsonify({"error": str(e)}), 500
