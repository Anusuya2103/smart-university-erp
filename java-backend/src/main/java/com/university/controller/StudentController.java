package com.university.controller;

import com.university.util.JdbcUtil;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api/students")
public class StudentController {

    private final JdbcUtil db;

    public StudentController(JdbcUtil db) { this.db = db; }

    @GetMapping("/")
    public List<Map<String, Object>> getAllStudents() {
        return db.query("""
            SELECT s.*, d.dept_name, d.dept_code
            FROM students s
            LEFT JOIN departments d ON s.dept_id = d.dept_id
            ORDER BY s.roll_no
        """);
    }

    @GetMapping("/{id}")
    public ResponseEntity<?> getStudent(@PathVariable int id) {
        return db.queryOne("""
            SELECT s.*, d.dept_name, d.dept_code
            FROM students s
            LEFT JOIN departments d ON s.dept_id = d.dept_id
            WHERE s.student_id = ?
        """, id)
        .map(ResponseEntity::ok)
        .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/{id}/report")
    public List<Map<String, Object>> getStudentReport(@PathVariable int id) {
        return db.query("""
            SELECT * FROM vw_student_report_card
            WHERE student_id = ?
            ORDER BY semester, course_code
        """, id);
    }

    @PostMapping("/")
    public ResponseEntity<Map<String, Object>> addStudent(@RequestBody Map<String, Object> data) {
        long studentId = db.nextVal("seq_student_id");
        db.update("""
            INSERT INTO students (student_id, roll_no, first_name, last_name, dob, gender,
                email, phone, dept_id, semester, year_of_join, status)
            VALUES (?, ?, ?, ?, TO_DATE(?, 'YYYY-MM-DD'), ?, ?, ?, ?, ?, ?, ?)
        """,
            studentId, data.get("roll_no"), data.get("first_name"), data.get("last_name"),
            data.get("dob"), data.get("gender"), data.get("email"), data.get("phone"),
            data.get("dept_id"), data.get("semester"), data.get("year_of_join"),
            data.getOrDefault("status", "active")
        );
        return ResponseEntity.status(201).body(Map.of(
            "message", "Student added successfully",
            "student_id", studentId
        ));
    }

    @PutMapping("/{id}")
    public ResponseEntity<Map<String, Object>> updateStudent(
            @PathVariable int id, @RequestBody Map<String, Object> data) {
        int rows = db.update("""
            UPDATE students SET first_name=?, last_name=?, email=?, phone=?, semester=?, status=?
            WHERE student_id=?
        """,
            data.get("first_name"), data.get("last_name"), data.get("email"),
            data.get("phone"), data.get("semester"), data.get("status"), id
        );
        if (rows == 0) return ResponseEntity.notFound().build();
        return ResponseEntity.ok(Map.of("message", "Student updated successfully"));
    }
}
