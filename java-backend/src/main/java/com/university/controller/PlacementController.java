package com.university.controller;

import com.university.util.JdbcUtil;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api/placements")
public class PlacementController {

    private final JdbcUtil db;
    public PlacementController(JdbcUtil db) { this.db = db; }

    @GetMapping("/")
    public List<Map<String, Object>> getAll() {
        return db.query("""
            SELECT p.*, s.first_name||' '||s.last_name AS student_name,
                   s.roll_no, d.dept_name, s.semester
            FROM placements p JOIN students s ON p.student_id=s.student_id
            JOIN departments d ON s.dept_id=d.dept_id
            ORDER BY p.package_lpa DESC
        """);
    }

    @GetMapping("/student/{id}")
    public List<Map<String, Object>> getStudentPlacements(@PathVariable int id) {
        return db.query(
            "SELECT * FROM placements WHERE student_id=? ORDER BY placement_date DESC", id);
    }

    @GetMapping("/summary")
    public List<Map<String, Object>> getSummary() {
        return db.query("""
            SELECT d.dept_name,
                   COUNT(CASE WHEN p.placement_type='campus' THEN 1 END) AS campus_placed,
                   COUNT(CASE WHEN p.placement_type='internship' THEN 1 END) AS internships,
                   ROUND(AVG(CASE WHEN p.placement_type='campus' THEN p.package_lpa END),2) AS avg_package,
                   MAX(CASE WHEN p.placement_type='campus' THEN p.package_lpa END) AS highest_package
            FROM departments d
            LEFT JOIN students s ON d.dept_id=s.dept_id
            LEFT JOIN placements p ON s.student_id=p.student_id
            GROUP BY d.dept_id, d.dept_name ORDER BY avg_package DESC NULLS LAST
        """);
    }
}
