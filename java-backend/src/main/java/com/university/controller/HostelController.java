package com.university.controller;

import com.university.util.JdbcUtil;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api/hostel")
public class HostelController {

    private final JdbcUtil db;
    public HostelController(JdbcUtil db) { this.db = db; }

    @GetMapping("/")
    public List<Map<String, Object>> getAll() {
        return db.query("""
            SELECT h.*, s.first_name||' '||s.last_name AS student_name,
                   s.roll_no, d.dept_name
            FROM hostel_allotments h JOIN students s ON h.student_id=s.student_id
            JOIN departments d ON s.dept_id=d.dept_id
            WHERE h.status='active' ORDER BY h.hostel_name, h.room_no
        """);
    }

    @GetMapping("/student/{id}")
    public Map<String, Object> getStudentHostel(@PathVariable int id) {
        return db.queryOne(
            "SELECT * FROM hostel_allotments WHERE student_id=? AND status='active'", id
        ).orElse(Map.of());
    }

    @GetMapping("/summary")
    public List<Map<String, Object>> getSummary() {
        return db.query("""
            SELECT hostel_name, COUNT(*) AS total_students,
                   SUM(CASE WHEN room_type='single' THEN 1 ELSE 0 END) AS single_rooms,
                   SUM(CASE WHEN room_type='double' THEN 1 ELSE 0 END) AS double_rooms,
                   SUM(CASE WHEN room_type='triple' THEN 1 ELSE 0 END) AS triple_rooms,
                   SUM(monthly_fee) AS total_monthly_revenue
            FROM hostel_allotments WHERE status='active'
            GROUP BY hostel_name ORDER BY hostel_name
        """);
    }
}
