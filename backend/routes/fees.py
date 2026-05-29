"""
Fees API routes
"""
from flask import Blueprint, jsonify, request
from backend.db import execute_query, execute_dml, get_next_id

fees_bp = Blueprint('fees', __name__)

@fees_bp.route('/student/<int:student_id>', methods=['GET'])
def get_student_fees(student_id):
    """Get fees for a student"""
    sql = """
        SELECT f.*, s.roll_no, s.first_name || ' ' || s.last_name as student_name
        FROM fees f
        JOIN students s ON f.student_id = s.student_id
        WHERE f.student_id = :student_id
        ORDER BY f.due_date DESC
    """
    try:
        fees = execute_query(sql, {"student_id": student_id})
        return jsonify(fees)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@fees_bp.route('/defaulters', methods=['GET'])
def get_fee_defaulters():
    """Get overdue fees, optionally filtered by year"""
    year = request.args.get('year')
    
    if year:
        sql = """
            SELECT f.*, s.roll_no, s.first_name || ' ' || s.last_name as student_name,
                   d.dept_name, TRUNC(SYSDATE - f.due_date) as days_overdue
            FROM fees f
            JOIN students s ON f.student_id = s.student_id
            JOIN departments d ON s.dept_id = d.dept_id
            WHERE f.academic_year = :year
            AND f.status IN ('pending', 'overdue')
            AND f.due_date < SYSDATE
            ORDER BY days_overdue DESC
        """
        params = {"year": year}
    else:
        sql = """
            SELECT f.*, s.roll_no, s.first_name || ' ' || s.last_name as student_name,
                   d.dept_name, TRUNC(SYSDATE - f.due_date) as days_overdue
            FROM fees f
            JOIN students s ON f.student_id = s.student_id
            JOIN departments d ON s.dept_id = d.dept_id
            WHERE f.status IN ('pending', 'overdue')
            AND f.due_date < SYSDATE
            ORDER BY days_overdue DESC
        """
        params = None
    
    try:
        defaulters = execute_query(sql, params)
        return jsonify(defaulters)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@fees_bp.route('/<int:fee_id>/pay', methods=['PUT'])
def mark_fee_paid(fee_id):
    """Mark a fee as paid"""
    sql = """
        UPDATE fees SET
            status = 'paid',
            paid_date = SYSDATE
        WHERE fee_id = :fee_id
    """
    try:
        rows = execute_dml(sql, {"fee_id": fee_id})
        if rows > 0:
            return jsonify({"message": "Fee marked as paid successfully"})
        else:
            return jsonify({"error": "Fee record not found"}), 404
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@fees_bp.route('/', methods=['POST'])
def add_fee():
    """Add a new fee record"""
    data = request.get_json()
    
    # Get next fee ID from sequence
    fee_id = get_next_id('seq_fee_id')
    
    sql = """
        INSERT INTO fees (
            fee_id, student_id, fee_type, amount, due_date, status, academic_year
        ) VALUES (
            :fee_id, :student_id, :fee_type, :amount, TO_DATE(:due_date, 'YYYY-MM-DD'),
            :status, :academic_year
        )
    """
    try:
        params = {
            "fee_id": fee_id,
            "student_id": data.get('student_id'),
            "fee_type": data.get('fee_type'),
            "amount": data.get('amount'),
            "due_date": data.get('due_date'),
            "status": data.get('status', 'pending'),
            "academic_year": data.get('academic_year')
        }
        execute_dml(sql, params)
        return jsonify({"message": "Fee record added successfully", "fee_id": fee_id}), 201
    except Exception as e:
        return jsonify({"error": str(e)}), 500
