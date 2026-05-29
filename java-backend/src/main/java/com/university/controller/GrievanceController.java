package com.university.controller;

import com.university.util.JdbcUtil;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api/grievances")
public class GrievanceController {

    private final JdbcUtil db;
    public GrievanceController(JdbcUtil db) { this.db = db; }

    @GetMapping("/")
    public List<Map<String, Object>> getAll() {
        return db.query("""
            SELECT g.*, s.first_name||' '||s.last_name AS student_name,
                   s.roll_no, d.dept_name,
                   f.first_name||' '||f.last_name AS assigned_to_name
            FROM grievances g JOIN students s ON g.student_id=s.student_id
            JOIN departments d ON s.dept_id=d.dept_id
            LEFT JOIN faculty f ON g.assigned_to=f.faculty_id
            ORDER BY g.filed_date DESC
        """);
    }

    @GetMapping("/student/{id}")
    public List<Map<String, Object>> getStudentGrievances(@PathVariable int id) {
        return db.query("""
            SELECT g.*, f.first_name||' '||f.last_name AS assigned_to_name
            FROM grievances g LEFT JOIN faculty f ON g.assigned_to=f.faculty_id
            WHERE g.student_id=? ORDER BY g.filed_date DESC
        """, id);
    }

    @PostMapping("/")
    public ResponseEntity<Map<String, Object>> fileGrievance(@RequestBody Map<String, Object> data) {
        db.update("""
            INSERT INTO grievances (grievance_id,student_id,category,subject,description,
                filed_date,assigned_to,status,priority)
            VALUES (seq_grievance_id.NEXTVAL,?,?,?,?,SYSDATE,?,'open',?)
        """,
            data.get("student_id"), data.get("category"), data.get("subject"),
            data.get("description"), data.getOrDefault("assigned_to", 201),
            data.getOrDefault("priority", "medium")
        );
        return ResponseEntity.status(201).body(Map.of("message", "Grievance filed successfully"));
    }

    @PutMapping("/{id}/resolve")
    public ResponseEntity<Map<String, Object>> resolve(
            @PathVariable int id, @RequestBody Map<String, Object> data) {
        int rows = db.update("""
            UPDATE grievances SET status='resolved', resolution=?, resolved_date=SYSDATE
            WHERE grievance_id=?
        """, data.get("resolution"), id);
        if (rows == 0) return ResponseEntity.notFound().build();
        return ResponseEntity.ok(Map.of("message", "Grievance resolved"));
    }
}
