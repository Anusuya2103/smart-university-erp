"""
AI Microservice - runs on port 5001
Handles risk prediction and chatbot for the Java Spring Boot backend
"""
from flask import Flask, jsonify, request
from flask_cors import CORS
import sys, os
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

app = Flask(__name__)
CORS(app, resources={r"/api/*": {"origins": ["http://localhost:5000", "http://127.0.0.1:5000"]}})

# ── RISK PREDICTION ────────────────────────────────────────────────────────

@app.route('/api/ai/predict/<int:student_id>', methods=['GET'])
def predict_student(student_id):
    try:
        from ai.risk_predictor import predict_risk
        from ai.db import execute_query
        rows = execute_query("""
            SELECT s.semester,
                   (SELECT ROUND(AVG(er.marks_obtained),2) FROM exam_results er
                    WHERE er.student_id=s.student_id AND er.exam_type='final') avg_marks,
                   (SELECT COUNT(*) FROM exam_results er
                    WHERE er.student_id=s.student_id AND er.grade='F') fail_count,
                   (SELECT ROUND(SUM(CASE WHEN a.is_present=1 THEN 1 ELSE 0 END)*100.0/NULLIF(COUNT(*),0),2)
                    FROM attendance a WHERE a.student_id=s.student_id) attendance_pct,
                   (SELECT COUNT(*) FROM fees f WHERE f.student_id=s.student_id
                    AND f.status IN ('pending','overdue') AND f.due_date < SYSDATE) overdue_fees
            FROM students s WHERE s.student_id=:sid
        """, {"sid": student_id})
        if not rows:
            return jsonify({"error": "Student not found"}), 404
        d = rows[0]
        result = predict_risk(
            attendance_pct=d.get('attendance_pct') or 0,
            avg_marks=d.get('avg_marks') or 0,
            fail_count=d.get('fail_count') or 0,
            overdue_fees=d.get('overdue_fees') or 0,
            semester=d.get('semester') or 4
        )
        result['student_id'] = student_id
        return jsonify(result)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@app.route('/api/ai/predict/all', methods=['GET'])
def predict_all():
    try:
        from ai.risk_predictor import predict_risk
        from ai.db import execute_query
        students = execute_query("""
            SELECT s.student_id, s.roll_no, s.first_name||' '||s.last_name AS student_name,
                   d.dept_name, s.semester,
                   (SELECT ROUND(AVG(er.marks_obtained),2) FROM exam_results er
                    WHERE er.student_id=s.student_id AND er.exam_type='final') avg_marks,
                   (SELECT COUNT(*) FROM exam_results er
                    WHERE er.student_id=s.student_id AND er.grade='F') fail_count,
                   (SELECT ROUND(SUM(CASE WHEN a.is_present=1 THEN 1 ELSE 0 END)*100.0/NULLIF(COUNT(*),0),2)
                    FROM attendance a WHERE a.student_id=s.student_id) attendance_pct,
                   (SELECT COUNT(*) FROM fees f WHERE f.student_id=s.student_id
                    AND f.status IN ('pending','overdue') AND f.due_date < SYSDATE) overdue_fees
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
            results.append({**s, **pred})
        results.sort(key=lambda x: x.get('risk_score', 0), reverse=True)
        return jsonify(results)
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@app.route('/api/ai/chat', methods=['POST'])
def chat():
    try:
        from ai.chatbot import get_chatbot_response
        data = request.get_json(silent=True)
        if not isinstance(data, dict):
            return jsonify({"error": "JSON request body is required"}), 400
        message = str(data.get('message') or '').strip()
        try:
            student_id = int(data.get('student_id', 1001))
        except (TypeError, ValueError):
            return jsonify({"error": "student_id must be an integer"}), 400
        if not message:
            return jsonify({"error": "Message is required"}), 400
        response = get_chatbot_response(message, student_id)
        return jsonify({"response": response, "intent_detected": True})
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@app.route('/api/ai/summary/<int:student_id>', methods=['GET'])
def summary(student_id):
    try:
        from ai.risk_predictor import predict_risk
        from ai.db import execute_query
        rows = execute_query("""
            SELECT s.semester,
                   (SELECT ROUND(AVG(er.marks_obtained),2) FROM exam_results er
                    WHERE er.student_id=s.student_id AND er.exam_type='final') avg_marks,
                   (SELECT COUNT(*) FROM exam_results er
                    WHERE er.student_id=s.student_id AND er.grade='F') fail_count,
                   (SELECT ROUND(SUM(CASE WHEN a.is_present=1 THEN 1 ELSE 0 END)*100.0/NULLIF(COUNT(*),0),2)
                    FROM attendance a WHERE a.student_id=s.student_id) attendance_pct,
                   (SELECT COUNT(*) FROM fees f WHERE f.student_id=s.student_id
                    AND f.status IN ('pending','overdue') AND f.due_date < SYSDATE) overdue_fees
            FROM students s WHERE s.student_id=:sid
        """, {"sid": student_id})
        if not rows:
            return jsonify({"error": "Student not found"}), 404
        d = rows[0]
        pred = predict_risk(
            attendance_pct=d.get('attendance_pct') or 0,
            avg_marks=d.get('avg_marks') or 0,
            fail_count=d.get('fail_count') or 0,
            overdue_fees=d.get('overdue_fees') or 0,
            semester=d.get('semester') or 4
        )
        recommendations = []
        if (d.get('attendance_pct') or 100) < 75:
            recommendations.append({"type": "warning", "message": f"Attendance is {d.get('attendance_pct')}%. Minimum required is 75%."})
        if (d.get('avg_marks') or 100) < 50:
            recommendations.append({"type": "danger", "message": f"Average marks ({d.get('avg_marks')}%) below passing threshold."})
        if (d.get('fail_count') or 0) > 0:
            recommendations.append({"type": "danger", "message": f"{d.get('fail_count')} failed subject(s). Meet your faculty advisor."})
        if (d.get('overdue_fees') or 0) > 0:
            recommendations.append({"type": "warning", "message": f"{d.get('overdue_fees')} overdue fee(s). Clear to avoid academic hold."})
        if not recommendations:
            recommendations.append({"type": "success", "message": "Great job! Keep up the good academic performance."})
        return jsonify({**pred, "recommendations": recommendations})
    except Exception as e:
        return jsonify({"error": str(e)}), 500

if __name__ == '__main__':
    print("Starting AI Microservice on port 5001")
    app.run(host='0.0.0.0', port=5001, debug=False)
