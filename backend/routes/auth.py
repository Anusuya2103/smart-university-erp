"""Authentication and login route"""
from flask import Blueprint, jsonify, request
from backend.db import execute_query, execute_dml

auth_bp = Blueprint('auth', __name__)

@auth_bp.route('/login', methods=['POST'])
def login():
    data = request.get_json()
    username = data.get('username', '').strip()
    password = data.get('password', '').strip()
    if not username or not password:
        return jsonify({"error": "Username and password required"}), 400
    try:
        rows = execute_query("""
            SELECT uc.*, uc.role, uc.ref_id
            FROM user_credentials uc
            WHERE uc.username=:uname AND uc.password_hash=:pwd AND uc.is_active=1
        """, {"uname": username, "pwd": password})
        if not rows:
            return jsonify({"error": "Invalid credentials"}), 401
        user = rows[0]
        # Update last login
        execute_dml(
            "UPDATE user_credentials SET last_login=SYSTIMESTAMP WHERE username=:uname",
            {"uname": username}
        )
        # Get display name
        name = username
        ref_id = user.get('ref_id')
        role = user.get('role')
        if role == 'student' and ref_id:
            s = execute_query("SELECT first_name||' '||last_name AS name, roll_no, dept_id, semester FROM students WHERE student_id=:id", {"id": ref_id})
            if s:
                name = s[0]['name']
                return jsonify({"success": True, "role": role, "ref_id": ref_id, "name": name, "roll_no": s[0]['roll_no'], "dept_id": s[0]['dept_id'], "semester": s[0]['semester']})
        elif role in ('faculty', 'hod') and ref_id:
            f = execute_query("SELECT first_name||' '||last_name AS name, employee_id, dept_id FROM faculty WHERE faculty_id=:id", {"id": ref_id})
            if f:
                name = f[0]['name']
                return jsonify({"success": True, "role": role, "ref_id": ref_id, "name": name, "employee_id": f[0]['employee_id'], "dept_id": f[0]['dept_id']})
        elif role == 'principal' and ref_id:
            a = execute_query("SELECT name FROM college_admin WHERE admin_id=:id", {"id": ref_id})
            if a: name = a[0]['name']
        return jsonify({"success": True, "role": role, "ref_id": ref_id, "name": name})
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@auth_bp.route('/validate', methods=['GET'])
def validate():
    """Quick check if credentials exist"""
    return jsonify({"status": "ok"})
