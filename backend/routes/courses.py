"""
Courses API routes
"""
from flask import Blueprint, jsonify, request
from backend.db import execute_query, execute_dml, get_next_id

courses_bp = Blueprint('courses', __name__)

@courses_bp.route('/', methods=['GET'])
def get_all_courses():
    """Get all courses joined with department name"""
    sql = """
        SELECT c.*, d.dept_name
        FROM courses c
        LEFT JOIN departments d ON c.dept_id = d.dept_id
        ORDER BY c.course_code
    """
    try:
        courses = execute_query(sql)
        return jsonify(courses)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@courses_bp.route('/<int:course_id>', methods=['GET'])
def get_course(course_id):
    """Get single course detail"""
    sql = """
        SELECT c.*, d.dept_name
        FROM courses c
        LEFT JOIN departments d ON c.dept_id = d.dept_id
        WHERE c.course_id = :course_id
    """
    try:
        courses = execute_query(sql, {"course_id": course_id})
        if courses:
            return jsonify(courses[0])
        else:
            return jsonify({"error": "Course not found"}), 404
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@courses_bp.route('/<int:course_id>/students', methods=['GET'])
def get_course_students(course_id):
    """Get enrolled students for a course"""
    sql = """
        SELECT s.student_id, s.roll_no, s.first_name, s.last_name,
               s.email, s.semester, e.enroll_date, e.status
        FROM enrollments e
        JOIN students s ON e.student_id = s.student_id
        WHERE e.course_id = :course_id
        ORDER BY s.roll_no
    """
    try:
        students = execute_query(sql, {"course_id": course_id})
        return jsonify(students)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@courses_bp.route('/', methods=['POST'])
def add_course():
    """Add a new course"""
    data = request.get_json()
    
    # Get next course ID from sequence
    course_id = get_next_id('seq_course_id')
    
    sql = """
        INSERT INTO courses (
            course_id, course_code, course_name, dept_id, credits,
            semester, course_type, max_students
        ) VALUES (
            :course_id, :course_code, :course_name, :dept_id, :credits,
            :semester, :course_type, :max_students
        )
    """
    try:
        params = {
            "course_id": course_id,
            "course_code": data.get('course_code'),
            "course_name": data.get('course_name'),
            "dept_id": data.get('dept_id'),
            "credits": data.get('credits'),
            "semester": data.get('semester'),
            "course_type": data.get('course_type'),
            "max_students": data.get('max_students')
        }
        execute_dml(sql, params)
        return jsonify({"message": "Course added successfully", "course_id": course_id}), 201
    except Exception as e:
        return jsonify({"error": str(e)}), 500
