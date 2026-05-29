"""
Exam Results API routes
"""
from flask import Blueprint, jsonify, request
from backend.db import execute_query, execute_dml, get_next_id

results_bp = Blueprint('results', __name__)

@results_bp.route('/student/<int:student_id>', methods=['GET'])
def get_student_results(student_id):
    """Get all results for a student, joined with course name"""
    sql = """
        SELECT er.*, c.course_code, c.course_name, c.credits
        FROM exam_results er
        JOIN courses c ON er.course_id = c.course_id
        WHERE er.student_id = :student_id
        ORDER BY er.semester, er.exam_date DESC
    """
    try:
        results = execute_query(sql, {"student_id": student_id})
        return jsonify(results)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@results_bp.route('/', methods=['POST'])
def add_result():
    """
    Add a new exam result
    Note: Grade is auto-set by Oracle trigger - do not pass grade
    """
    data = request.get_json()
    
    # Get next result ID from sequence
    result_id = get_next_id('seq_result_id')
    
    sql = """
        INSERT INTO exam_results (
            result_id, student_id, course_id, exam_type, marks_obtained,
            max_marks, semester, academic_year, exam_date
        ) VALUES (
            :result_id, :student_id, :course_id, :exam_type, :marks_obtained,
            :max_marks, :semester, :academic_year, TO_DATE(:exam_date, 'YYYY-MM-DD')
        )
    """
    try:
        params = {
            "result_id": result_id,
            "student_id": data.get('student_id'),
            "course_id": data.get('course_id'),
            "exam_type": data.get('exam_type'),
            "marks_obtained": data.get('marks_obtained'),
            "max_marks": data.get('max_marks'),
            "semester": data.get('semester'),
            "academic_year": data.get('academic_year'),
            "exam_date": data.get('exam_date')
        }
        execute_dml(sql, params)
        return jsonify({
            "message": "Result added successfully. Grade auto-assigned by Oracle trigger.",
            "result_id": result_id
        }), 201
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@results_bp.route('/toppers', methods=['GET'])
def get_toppers():
    """Get topper list, optionally filtered by year"""
    year = request.args.get('year')
    
    if year:
        sql = """
            SELECT * FROM vw_topper_list
            WHERE academic_year = :year
            ORDER BY course_code
        """
        params = {"year": year}
    else:
        sql = """
            SELECT * FROM vw_topper_list
            ORDER BY academic_year DESC, course_code
        """
        params = None
    
    try:
        toppers = execute_query(sql, params)
        return jsonify(toppers)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@results_bp.route('/<int:result_id>', methods=['PUT'])
def update_result(result_id):
    """Update an exam result"""
    data = request.get_json()
    
    sql = """
        UPDATE exam_results SET
            marks_obtained = :marks_obtained,
            exam_date = TO_DATE(:exam_date, 'YYYY-MM-DD')
        WHERE result_id = :result_id
    """
    try:
        params = {
            "result_id": result_id,
            "marks_obtained": data.get('marks_obtained'),
            "exam_date": data.get('exam_date')
        }
        rows = execute_dml(sql, params)
        if rows > 0:
            return jsonify({"message": "Result updated successfully"})
        else:
            return jsonify({"error": "Result not found"}), 404
    except Exception as e:
        return jsonify({"error": str(e)}), 500
