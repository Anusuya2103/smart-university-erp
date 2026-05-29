package com.university.controller;

import com.university.util.JdbcUtil;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api/hierarchy")
public class HierarchyController {

    private final JdbcUtil db;
    public HierarchyController(JdbcUtil db) { this.db = db; }

    @GetMapping("/admin")
    public List<Map<String, Object>> getCollegeAdmin() {
        return db.query("SELECT * FROM college_admin WHERE is_active=1 ORDER BY admin_id");
    }

    @GetMapping("/faculty-roles")
    public List<Map<String, Object>> getFacultyRoles(
            @RequestParam(required = false) Integer dept_id,
            @RequestParam(required = false) String role_type) {
        StringBuilder sql = new StringBuilder("""
            SELECT fr.*, f.first_name||' '||f.last_name AS faculty_name,
                   f.designation, f.email, d.dept_name
            FROM faculty_roles fr JOIN faculty f ON fr.faculty_id=f.faculty_id
            LEFT JOIN departments d ON fr.dept_id=d.dept_id
            WHERE fr.is_active=1
        """);
        List<Object> params = new ArrayList<>();
        if (dept_id != null) { sql.append(" AND fr.dept_id=?"); params.add(dept_id); }
        if (role_type != null) { sql.append(" AND fr.role_type=?"); params.add(role_type); }
        sql.append(" ORDER BY fr.dept_id NULLS LAST, fr.role_type");
        return db.query(sql.toString(), params.toArray());
    }

    @GetMapping("/faculty/{id}/roles")
    public List<Map<String, Object>> getFacultyRoles(@PathVariable int id) {
        return db.query("SELECT * FROM faculty_roles WHERE faculty_id=? AND is_active=1", id);
    }

    @GetMapping("/tutor/{id}/students")
    public List<Map<String, Object>> getTutorStudents(@PathVariable int id) {
        return db.query("""
            SELECT ta.*, s.roll_no, s.first_name||' '||s.last_name AS student_name,
                   s.semester, s.status AS student_status, d.dept_name,
                   cgpa.cgpa, cgpa.active_arrears, cgpa.credits_earned,
                   (SELECT ROUND(SUM(CASE WHEN a.is_present=1 THEN 1 ELSE 0 END)*100.0/NULLIF(COUNT(*),0),1)
                    FROM attendance a WHERE a.student_id=s.student_id) AS att_pct,
                   (SELECT COUNT(*) FROM fees f WHERE f.student_id=s.student_id
                    AND f.status IN ('pending','overdue') AND f.due_date < SYSDATE) AS overdue_fees
            FROM tutor_assignments ta JOIN students s ON ta.student_id=s.student_id
            JOIN departments d ON s.dept_id=d.dept_id
            LEFT JOIN vw_student_cgpa cgpa ON cgpa.student_id=s.student_id
            WHERE ta.tutor_id=? AND ta.is_active=1 ORDER BY s.roll_no
        """, id);
    }

    @GetMapping("/student/{id}/tutor")
    public Map<String, Object> getStudentTutor(@PathVariable int id) {
        return db.queryOne("""
            SELECT ta.*, f.first_name||' '||f.last_name AS tutor_name,
                   f.email, f.phone, f.designation
            FROM tutor_assignments ta JOIN faculty f ON ta.tutor_id=f.faculty_id
            WHERE ta.student_id=? AND ta.is_active=1
        """, id).orElse(Map.of());
    }

    @GetMapping("/achievements/student/{id}")
    public List<Map<String, Object>> getStudentAchievements(@PathVariable int id) {
        return db.query("""
            SELECT sa.*, f.first_name||' '||f.last_name AS verified_by_name
            FROM student_achievements sa
            LEFT JOIN faculty f ON sa.verified_by=f.faculty_id
            WHERE sa.student_id=? ORDER BY sa.achievement_date DESC
        """, id);
    }

    @GetMapping("/achievements/students/all")
    public List<Map<String, Object>> getAllStudentAchievements(
            @RequestParam(required = false) String category) {
        if (category != null) {
            return db.query("""
                SELECT sa.achievement_id, sa.student_id, sa.category, sa.title,
                       sa.description, sa.achievement_date, sa.level AS achievement_level,
                       sa.position AS position_won, sa.award_amount, sa.certificate_no,
                       s.roll_no, s.first_name||' '||s.last_name AS student_name,
                       d.dept_name FROM student_achievements sa
                JOIN students s ON sa.student_id=s.student_id
                JOIN departments d ON s.dept_id=d.dept_id
                WHERE sa.category=? ORDER BY sa.achievement_date DESC
            """, category);
        }
        return db.query("""
            SELECT sa.achievement_id, sa.student_id, sa.category, sa.title,
                   sa.description, sa.achievement_date, sa.level AS achievement_level,
                   sa.position AS position_won, sa.award_amount, sa.certificate_no,
                   s.roll_no, s.first_name||' '||s.last_name AS student_name,
                   d.dept_name FROM student_achievements sa
            JOIN students s ON sa.student_id=s.student_id
            JOIN departments d ON s.dept_id=d.dept_id
            ORDER BY sa.achievement_date DESC
        """);
    }

    @GetMapping("/achievements/faculty/all")
    public List<Map<String, Object>> getAllFacultyAchievements() {
        return db.query("""
            SELECT fa.achievement_id, fa.faculty_id, fa.category, fa.title,
                   fa.description, fa.achievement_date, fa.journal_conference,
                   fa.impact_factor, fa.funding_amount, fa.funding_agency,
                   fa.co_authors, fa.doi_isbn, fa.level AS achievement_level,
                   f.first_name||' '||f.last_name AS faculty_name,
                   d.dept_name, f.designation
            FROM faculty_achievements fa JOIN faculty f ON fa.faculty_id=f.faculty_id
            JOIN departments d ON f.dept_id=d.dept_id
            ORDER BY fa.achievement_date DESC
        """);
    }

    @GetMapping("/achievements/dept/all")
    public List<Map<String, Object>> getDeptAchievements() {
        return db.query("""
            SELECT da.*, d.dept_name, d.dept_code FROM dept_achievements da
            JOIN departments d ON da.dept_id=d.dept_id
            ORDER BY da.achievement_date DESC
        """);
    }

    @GetMapping("/achievements/summary")
    public Map<String, Object> getAchievementsSummary() {
        return Map.of(
            "student_achievements", db.query("""
                SELECT category, COUNT(*) AS cnt,
                       SUM(CASE WHEN achievement_level='international' THEN 1 ELSE 0 END) AS intl,
                       SUM(NVL(award_amount,0)) AS total_prize
                FROM student_achievements GROUP BY category ORDER BY cnt DESC
            """),
            "faculty_achievements", db.query("""
                SELECT category, COUNT(*) AS cnt, SUM(NVL(funding_amount,0)) AS total_funding
                FROM faculty_achievements GROUP BY category ORDER BY cnt DESC
            """)
        );
    }

    @GetMapping("/gate/all")
    public List<Map<String, Object>> getGateAll() {
        return db.query("""
            SELECT gr.*, s.roll_no, s.first_name||' '||s.last_name AS student_name,
                   d.dept_name FROM gate_registrations gr
            JOIN students s ON gr.student_id=s.student_id
            JOIN departments d ON s.dept_id=d.dept_id
            ORDER BY gr.exam_year DESC, gr.gate_rank NULLS LAST
        """);
    }

    @GetMapping("/gate/student/{id}")
    public List<Map<String, Object>> getStudentGate(@PathVariable int id) {
        return db.query("SELECT * FROM gate_registrations WHERE student_id=? ORDER BY exam_year DESC", id);
    }

    @GetMapping("/workload/{id}")
    public Map<String, Object> getFacultyWorkload(@PathVariable int id) {
        List<Map<String, Object>> subjects = db.query("""
            SELECT fw.*, c.course_code, c.course_name, c.credits, c.semester AS course_semester
            FROM faculty_workload fw JOIN courses c ON fw.course_id=c.course_id
            WHERE fw.faculty_id=? AND fw.academic_year='2025-26'
            ORDER BY fw.semester, c.course_code
        """, id);
        int totalHours = subjects.stream()
            .mapToInt(s -> s.get("hours_per_week") != null ? ((Number) s.get("hours_per_week")).intValue() : 0)
            .sum();
        return Map.of("subjects", subjects, "total_hours_per_week", totalHours);
    }
}
