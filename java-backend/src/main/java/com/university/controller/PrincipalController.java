package com.university.controller;

import com.university.util.JdbcUtil;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api/principal")
public class PrincipalController {

    private final JdbcUtil db;
    public PrincipalController(JdbcUtil db) { this.db = db; }

    @GetMapping("/overview")
    public Map<String, Object> getOverview() {
        List<Map<String, Object>> statsList = db.query("""
            SELECT
                (SELECT COUNT(*) FROM students WHERE status='active') AS total_students,
                (SELECT COUNT(*) FROM faculty WHERE status='active') AS total_faculty,
                (SELECT COUNT(*) FROM departments) AS total_depts,
                (SELECT COUNT(*) FROM courses) AS total_courses,
                (SELECT COUNT(*) FROM placements WHERE placement_type='campus') AS campus_placed,
                (SELECT ROUND(AVG(package_lpa),2) FROM placements WHERE placement_type='campus') AS avg_package,
                (SELECT MAX(package_lpa) FROM placements WHERE placement_type='campus') AS highest_package,
                (SELECT COUNT(*) FROM grievances WHERE status='open') AS open_grievances,
                (SELECT COUNT(*) FROM arrears WHERE cleared=0) AS active_arrears,
                (SELECT COUNT(*) FROM student_achievements) AS total_achievements,
                (SELECT COUNT(*) FROM faculty_achievements) AS faculty_publications
            FROM dual
        """);
        Map<String, Object> stats = statsList.isEmpty() ? new HashMap<>() : statsList.get(0);

        List<Map<String, Object>> deptStats = db.query("""
            SELECT d.dept_name, d.dept_code,
                   COUNT(DISTINCT s.student_id) AS students,
                   COUNT(DISTINCT f.faculty_id) AS faculty,
                   ROUND(AVG(er.marks_obtained),1) AS avg_marks,
                   COUNT(DISTINCT CASE WHEN p.placement_type='campus' THEN p.placement_id END) AS placed,
                   ROUND(AVG(CASE WHEN p.placement_type='campus' THEN p.package_lpa END),2) AS avg_pkg
            FROM departments d
            LEFT JOIN students s ON d.dept_id=s.dept_id AND s.status='active'
            LEFT JOIN faculty f ON d.dept_id=f.dept_id AND f.status='active'
            LEFT JOIN exam_results er ON s.student_id=er.student_id AND er.exam_type='final'
            LEFT JOIN placements p ON s.student_id=p.student_id
            GROUP BY d.dept_id, d.dept_name, d.dept_code ORDER BY d.dept_name
        """);

        List<Map<String, Object>> topStudents = db.query("""
            SELECT s.roll_no, s.first_name||' '||s.last_name AS name,
                   d.dept_name, cgpa.cgpa, cgpa.credits_earned
            FROM vw_student_cgpa cgpa JOIN students s ON cgpa.student_id=s.student_id
            JOIN departments d ON s.dept_id=d.dept_id
            WHERE cgpa.cgpa IS NOT NULL ORDER BY cgpa.cgpa DESC
            FETCH FIRST 10 ROWS ONLY
        """);

        return Map.of("stats", stats, "dept_stats", deptStats, "top_students", topStudents);
    }

    @GetMapping("/financial-summary")
    public Map<String, Object> getFinancialSummary() {
        List<Map<String,Object>> feeList = db.query("""
            SELECT SUM(CASE WHEN status='paid' THEN amount ELSE 0 END) AS collected,
                   SUM(CASE WHEN status IN ('pending','overdue') THEN amount ELSE 0 END) AS outstanding,
                   COUNT(CASE WHEN status='overdue' THEN 1 END) AS overdue_count
            FROM fees
        """);
        List<Map<String,Object>> salaryList = db.query("""
            SELECT SUM(gross_salary) AS total_gross, SUM(net_salary) AS total_net,
                   COUNT(DISTINCT faculty_id) AS faculty_count
            FROM faculty_salary WHERE month=1 AND year=2025
        """);
        List<Map<String,Object>> schList = db.query(
            "SELECT COUNT(*) AS count, SUM(amount) AS total_amount FROM scholarships");
        Map<String, Object> fees = feeList.isEmpty() ? new HashMap<>() : feeList.get(0);
        Map<String, Object> salary = salaryList.isEmpty() ? new HashMap<>() : salaryList.get(0);
        Map<String, Object> scholarships = schList.isEmpty() ? new HashMap<>() : schList.get(0);

        return Map.of(
            "fee_collection", fees,
            "salary_outflow", salary,
            "scholarships", scholarships
        );
    }
}
