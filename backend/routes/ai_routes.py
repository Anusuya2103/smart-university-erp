"""
AI Routes - Risk Prediction and Chatbot endpoints
"""
from flask import Blueprint, jsonify, request
from backend.db import execute_query

ai_bp = Blueprint('ai', __name__)

def _get_student_features(student_id):
    rows = execute_query("""
        SELECT s.semester,
               (SELECT ROUND(AVG(er.marks_obtained),2) FROM exam_results er
                WHERE er.student_id=s.student_id AND er.exam_type='final') avg_marks,
               (SELECT COUNT(*) FROM exam_results er
                WHERE er.student_id=s.student_id AND er.grade='F') fail_count,
               (SELECT ROUND(SUM(CASE WHEN a.is_present=1 THEN 1 ELSE 0 END)*100.0/NULLIF(COUNT(*),0),2)
                FROM attendance a WHERE a.student_id=s.student_id) attendance_pct,
               (SELECT COUNT(*) FROM fees f
                WHERE f.student_id=s.student_id AND f.status IN ('pending','overdue')
                AND f.due_date < SYSDATE) overdue_fees
        FROM students s WHERE s.student_id=:sid
    """, {"sid": student_id})
    return rows[0] if rows else None

@ai_bp.route('/predict/<int:student_id>', methods=['GET'])
def predict_student_risk(student_id):
    """Predict risk level for a specific student using ML model."""
    try:
        from ai.risk_predictor import predict_risk
        data = _get_student_features(student_id)
        if not data:
            return jsonify({"error": "Student not found"}), 404
        result = predict_risk(
            attendance_pct=data.get('attendance_pct') or 0,
            avg_marks=data.get('avg_marks') or 0,
            fail_count=data.get('fail_count') or 0,
            overdue_fees=data.get('overdue_fees') or 0,
            semester=data.get('semester') or 4
        )
        result['student_id'] = student_id
        result['input_features'] = {
            'attendance_pct': data.get('attendance_pct'),
            'avg_marks': data.get('avg_marks'),
            'fail_count': data.get('fail_count'),
            'overdue_fees': data.get('overdue_fees'),
            'semester': data.get('semester')
        }
        return jsonify(result)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@ai_bp.route('/predict/all', methods=['GET'])
def predict_all_students():
    """Run risk prediction for all active students."""
    try:
        from ai.risk_predictor import predict_risk
        students = execute_query("""
            SELECT s.student_id, s.roll_no,
                   s.first_name||' '||s.last_name AS student_name,
                   d.dept_name, s.semester,
                   (SELECT ROUND(AVG(er.marks_obtained),2) FROM exam_results er
                    WHERE er.student_id=s.student_id AND er.exam_type='final') avg_marks,
                   (SELECT COUNT(*) FROM exam_results er
                    WHERE er.student_id=s.student_id AND er.grade='F') fail_count,
                   (SELECT ROUND(SUM(CASE WHEN a.is_present=1 THEN 1 ELSE 0 END)*100.0/NULLIF(COUNT(*),0),2)
                    FROM attendance a WHERE a.student_id=s.student_id) attendance_pct,
                   (SELECT COUNT(*) FROM fees f
                    WHERE f.student_id=s.student_id AND f.status IN ('pending','overdue')
                    AND f.due_date < SYSDATE) overdue_fees
            FROM students s JOIN departments d ON s.dept_id=d.dept_id
            WHERE s.status='active' ORDER BY s.student_id
        """)
        results = []
        for s in students:
            pred = predict_risk(
                attendance_pct=s.get('attendance_pct') or 0,
                avg_marks=s.get('avg_marks') or 0,
                fail_count=s.get('fail_count') or 0,
                overdue_fees=s.get('overdue_fees') or 0,
                semester=s.get('semester') or 4
            )
            results.append({
                'student_id': s['student_id'],
                'roll_no': s['roll_no'],
                'student_name': s['student_name'],
                'dept_name': s['dept_name'],
                'semester': s['semester'],
                'attendance_pct': s.get('attendance_pct'),
                'avg_marks': s.get('avg_marks'),
                'fail_count': s.get('fail_count'),
                'overdue_fees': s.get('overdue_fees'),
                **pred
            })
        results.sort(key=lambda x: x['risk_score'], reverse=True)
        return jsonify(results)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@ai_bp.route('/chat', methods=['POST'])
def chat():
    """Chatbot endpoint — accepts message and student_id."""
    try:
        from ai.chatbot import get_chatbot_response
        data = request.get_json()
        message = data.get('message', '').strip()
        student_id = int(data.get('student_id', 1001))
        if not message:
            return jsonify({"error": "Message is required"}), 400
        response = get_chatbot_response(message, student_id)
        return jsonify({"response": response, "intent_detected": True})
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@ai_bp.route('/summary/<int:student_id>', methods=['GET'])
def student_ai_summary(student_id):
    """Full AI summary for a student — risk + recommendations."""
    try:
        from ai.risk_predictor import predict_risk
        data = _get_student_features(student_id)
        if not data:
            return jsonify({"error": "Student not found"}), 404
        pred = predict_risk(
            attendance_pct=data.get('attendance_pct') or 0,
            avg_marks=data.get('avg_marks') or 0,
            fail_count=data.get('fail_count') or 0,
            overdue_fees=data.get('overdue_fees') or 0,
            semester=data.get('semester') or 4
        )
        # Build recommendations
        recommendations = []
        att = data.get('attendance_pct') or 0
        marks = data.get('avg_marks') or 0
        fails = data.get('fail_count') or 0
        fees = data.get('overdue_fees') or 0

        if att < 75:
            recommendations.append({"type": "warning", "message": f"Attendance is {att}%. Minimum required is 75%. Attend at least {max(0, round((0.75 * (att/100 * 20 + 20) - att/100 * 20)))} more classes."})
        if marks < 50:
            recommendations.append({"type": "danger", "message": f"Average marks ({marks}%) are below passing threshold. Consider extra tutoring."})
        if fails > 0:
            recommendations.append({"type": "danger", "message": f"You have {fails} failed subject(s). Please meet your faculty advisor."})
        if fees > 0:
            recommendations.append({"type": "warning", "message": f"You have {fees} overdue fee(s). Please clear them to avoid academic hold."})
        if not recommendations:
            recommendations.append({"type": "success", "message": "Great job! Keep up the good academic performance."})

        return jsonify({**pred, "recommendations": recommendations, "features": data})
    except Exception as e:
        return jsonify({"error": str(e)}), 500
