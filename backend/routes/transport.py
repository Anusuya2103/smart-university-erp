from flask import Blueprint, jsonify, request
from backend.db import execute_query

transport_bp = Blueprint('transport', __name__)

@transport_bp.route('/routes', methods=['GET'])
def get_routes():
    try:
        return jsonify(execute_query("SELECT * FROM bus_routes WHERE is_active=1 ORDER BY route_no"))
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@transport_bp.route('/student/<int:student_id>', methods=['GET'])
def get_student_bus(student_id):
    try:
        rows = execute_query("""
            SELECT ba.*, br.route_name, br.route_no, br.departure_time,
                   br.arrival_time, br.stops, br.driver_name, br.vehicle_no
            FROM bus_allocations ba JOIN bus_routes br ON ba.route_id=br.route_id
            WHERE ba.student_id=:sid AND ba.status='active'
        """, {"sid": student_id})
        return jsonify(rows[0] if rows else {})
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@transport_bp.route('/all-allocations', methods=['GET'])
def get_all_allocations():
    try:
        return jsonify(execute_query("""
            SELECT ba.*, s.roll_no, s.first_name||' '||s.last_name AS student_name,
                   d.dept_name, br.route_name, br.route_no
            FROM bus_allocations ba
            JOIN students s ON ba.student_id=s.student_id
            JOIN departments d ON s.dept_id=d.dept_id
            JOIN bus_routes br ON ba.route_id=br.route_id
            WHERE ba.status='active' ORDER BY br.route_no, s.roll_no
        """))
    except Exception as e:
        return jsonify({"error": str(e)}), 500
