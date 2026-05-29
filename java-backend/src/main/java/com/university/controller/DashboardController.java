package com.university.controller;

import com.university.util.JdbcUtil;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api/dashboard")
public class DashboardController {

    private final JdbcUtil db;
    public DashboardController(JdbcUtil db) { this.db = db; }

    @GetMapping("/summary")
    public Map<String, Object> getSummary() {
        long students = ((Number) db.query("SELECT COUNT(*) AS cnt FROM students").get(0).get("cnt")).longValue();
        long faculty  = ((Number) db.query("SELECT COUNT(*) AS cnt FROM faculty").get(0).get("cnt")).longValue();
        long courses  = ((Number) db.query("SELECT COUNT(*) AS cnt FROM courses").get(0).get("cnt")).longValue();
        long pending  = ((Number) db.query("SELECT COUNT(*) AS cnt FROM fees WHERE status IN ('pending','overdue')").get(0).get("cnt")).longValue();
        List<Map<String, Object>> deptSummary = db.query("SELECT * FROM vw_dept_summary");
        Map<String, Object> result = new HashMap<>();
        result.put("total_students", students);
        result.put("total_faculty", faculty);
        result.put("total_courses", courses);
        result.put("pending_fees", pending);
        result.put("department_summary", deptSummary);
        return result;
    }

    @GetMapping("/at-risk")
    public List<Map<String, Object>> getAtRisk() {
        return db.query("""
            SELECT s.student_id, s.roll_no,
                   s.first_name||' '||s.last_name AS student_name, d.dept_name,
                   ROUND((SELECT COUNT(*)*100.0/NULLIF(COUNT(a.att_id),0)
                          FROM attendance a WHERE a.student_id=s.student_id AND a.is_present=1),2) AS attendance_pct,
                   ROUND(AVG(er.marks_obtained),2) AS avg_marks
            FROM students s JOIN departments d ON s.dept_id=d.dept_id
            LEFT JOIN attendance a ON s.student_id=a.student_id
            LEFT JOIN exam_results er ON s.student_id=er.student_id
            GROUP BY s.student_id,s.roll_no,s.first_name,s.last_name,d.dept_name
            HAVING (SELECT COUNT(*)*100.0/NULLIF(COUNT(a.att_id),0)
                    FROM attendance a WHERE a.student_id=s.student_id) < 75
                OR AVG(er.marks_obtained) < 50
            ORDER BY avg_marks ASC
        """);
    }

    @GetMapping("/departments")
    public List<Map<String, Object>> getDepartments() {
        return db.query("SELECT * FROM departments ORDER BY dept_name");
    }

    @GetMapping("/faculty")
    public List<Map<String, Object>> getFaculty() {
        return db.query("""
            SELECT f.*, d.dept_name FROM faculty f
            LEFT JOIN departments d ON f.dept_id=d.dept_id
            ORDER BY f.last_name
        """);
    }

    @GetMapping("/timetable")
    public List<Map<String, Object>> getTimetable(@RequestParam(required = false) Integer semester) {
        if (semester != null) {
            return db.query("""
                SELECT t.slot_id, t.day_of_week, t.start_time, t.end_time,
                       t.room_no, t.semester, t.academic_year,
                       c.course_code, c.course_name, c.credits,
                       f.first_name||' '||f.last_name AS faculty_name, f.designation
                FROM timetable t
                JOIN courses c ON t.course_id=c.course_id
                JOIN faculty f ON t.faculty_id=f.faculty_id
                WHERE t.semester=? AND t.academic_year='2025-26'
                ORDER BY DECODE(t.day_of_week,'Monday',1,'Tuesday',2,'Wednesday',3,'Thursday',4,'Friday',5,6), t.start_time
            """, semester);
        }
        return db.query("""
            SELECT t.slot_id, t.day_of_week, t.start_time, t.end_time,
                   t.room_no, t.semester, t.academic_year,
                   c.course_code, c.course_name, c.credits,
                   f.first_name||' '||f.last_name AS faculty_name, f.designation
            FROM timetable t
            JOIN courses c ON t.course_id=c.course_id
            JOIN faculty f ON t.faculty_id=f.faculty_id
            WHERE t.academic_year='2025-26'
            ORDER BY t.semester,
                     DECODE(t.day_of_week,'Monday',1,'Tuesday',2,'Wednesday',3,'Thursday',4,'Friday',5,6),
                     t.start_time
        """);
    }

    @GetMapping("/db-info")
    public List<Map<String, Object>> getDbInfo() {
        List<Map<String, Object>> tables = db.query(
            "SELECT table_name FROM user_tables ORDER BY table_name");
        for (Map<String, Object> t : tables) {
            String name = (String) t.get("table_name");
            try {
                long cnt = (long) db.queryOne("SELECT COUNT(*) AS cnt FROM " + name).get().get("cnt");
                t.put("live_count", cnt);
            } catch (Exception e) {
                t.put("live_count", 0);
            }
        }
        return tables;
    }
}
