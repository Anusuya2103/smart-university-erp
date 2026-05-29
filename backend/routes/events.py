from flask import Blueprint, jsonify, request
from backend.db import execute_query, execute_dml

events_bp = Blueprint('events', __name__)

@events_bp.route('/', methods=['GET'])
def get_all_events():
    sql = """
        SELECT e.*,
               (SELECT COUNT(*) FROM event_registrations er WHERE er.event_id=e.event_id) registered_count
        FROM events e ORDER BY e.event_date DESC
    """
    try:
        return jsonify(execute_query(sql))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@events_bp.route('/<int:event_id>/register', methods=['POST'])
def register_event(event_id):
    data = request.get_json()
    student_id = data.get('student_id')
    # Check if already registered
    existing = execute_query(
        "SELECT reg_id FROM event_registrations WHERE event_id=:eid AND student_id=:sid",
        {"eid": event_id, "sid": student_id}
    )
    if existing:
        return jsonify({"error": "Already registered for this event"}), 400
    try:
        execute_dml(
            "INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,:eid,:sid,SYSTIMESTAMP,'registered')",
            {"eid": event_id, "sid": student_id}
        )
        return jsonify({"message": "Registered successfully"}), 201
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@events_bp.route('/student/<int:student_id>', methods=['GET'])
def get_student_events(student_id):
    sql = """
        SELECT e.*, er.registered_at, er.status AS reg_status
        FROM event_registrations er
        JOIN events e ON er.event_id=e.event_id
        WHERE er.student_id=:sid ORDER BY e.event_date DESC
    """
    try:
        return jsonify(execute_query(sql, {"sid": student_id}))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@events_bp.route('/notifications', methods=['GET'])
def get_notifications():
    role = request.args.get('role', 'all')
    sql = """
        SELECT * FROM notifications
        WHERE (target_role=:role OR target_role='all') AND is_active=1
        ORDER BY created_at DESC
    """
    try:
        return jsonify(execute_query(sql, {"role": role}))
    except Exception as e:
        return jsonify({"error": str(e)}), 500
