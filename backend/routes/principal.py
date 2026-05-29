"""Principal Dashboard - Full university overview"""
from flask import Blueprint, jsonify
from backend.db import execute_query

principal_bp = Blueprint('principal', __name__)

@principal_bp.route('/overview', methods=['GET'])
def overview():
    try:
        stats = execute_query("""
            SELECT
                (SELECT COUNT(*) FROM students WHERE status='active') total_students,
                (SELECT COUNT(*) FROM faculty WHERE status='active') total_faculty,
                (SELECT COUNT(*) FROM departments) total_depts,
                (SELECT COUNT(*) FROM courses) total_courses,
                (SELECT COUNT(*) FROM placements WHERE placement_type='campus') campus_placed,
                (SELECT ROUND(AVG(package_lpa),2) FROM placements WHERE placement_type='campus') avg_package,
                (SELECT MAX(package_lpa) FROM placements WHERE placement_type='campus') highest_package,
                (SELECT COUNT(*) FROM grievances WHERE status='open') open_grievances,
                (SELECT COUNT(*) FROM arrears WHERE cleared=0) active_arrears,
                (SELECT COUNT(*) FROM fees WHERE status IN ('pending','overdue') AND due_date < SYSDATE) fee_defaulters,
                (SELECT COUNT(*) FROM student_achievements) total_achievements,
                (SELECT COUNT(*) FROM faculty_achievements) faculty_publications
            FROM dual
        """)
        dept_stats = execute_query("""
            SELECT d.dept_name, d.dept_code,
                   COUNT(DISTINCT s.student_id) students,
                   COUNT(DISTINCT f.faculty_id) faculty,
                   ROUND(AVG(er.marks_obtained),1) avg_marks,
                   COUNT(DISTINCT CASE WHEN p.placement_type='campus' THEN p.placement_id END) placed,
                   ROUND(AVG(CASE WHEN p.placement_type='campus' THEN p.package_lpa END),2) avg_pkg
            FROM departments d
            LEFT JOIN students s ON d.dept_id=s.dept_id AND s.status='active'
            LEFT JOIN faculty f ON d.dept_id=f.dept_id AND f.status='active'
            LEFT JOIN exam_results er ON s.student_id=er.student_id AND er.exam_type='final'
            LEFT JOIN placements p ON s.student_id=p.student_id
            GROUP BY d.dept_id, d.dept_name, d.dept_code
            ORDER BY d.dept_name
        """)
        top_students = execute_query("""
            SELECT s.roll_no, s.first_name||' '||s.last_name AS name,
                   d.dept_name, cgpa.cgpa, cgpa.credits_earned
            FROM vw_student_cgpa cgpa
            JOIN students s ON cgpa.student_id=s.student_id
            JOIN departments d ON s.dept_id=d.dept_id
            WHERE cgpa.cgpa IS NOT NULL
            ORDER BY cgpa.cgpa DESC
            FETCH FIRST 10 ROWS ONLY
        """)
        return jsonify({
            "stats": stats[0] if stats else {},
            "dept_stats": dept_stats,
            "top_students": top_students
        })
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@principal_bp.route('/financial-summary', methods=['GET'])
def financial_summary():
    try:
        fees = execute_query("""
            SELECT
                SUM(CASE WHEN status='paid' THEN amount ELSE 0 END) collected,
                SUM(CASE WHEN status IN ('pending','overdue') THEN amount ELSE 0 END) outstanding,
                COUNT(CASE WHEN status='overdue' THEN 1 END) overdue_count
            FROM fees
        """)
        salary = execute_query("""
            SELECT SUM(gross_salary) total_gross, SUM(net_salary) total_net,
                   COUNT(DISTINCT faculty_id) faculty_count
            FROM faculty_salary WHERE month=1 AND year=2025
        """)
        scholarships = execute_query("""
            SELECT COUNT(*) count, SUM(amount) total_amount FROM scholarships
        """)
        return jsonify({
            "fee_collection": fees[0] if fees else {},
            "salary_outflow": salary[0] if salary else {},
            "scholarships": scholarships[0] if scholarships else {}
        })
    except Exception as e:
        return jsonify({"error": str(e)}), 500
