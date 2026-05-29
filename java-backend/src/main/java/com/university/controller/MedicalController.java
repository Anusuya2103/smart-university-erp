package com.university.controller;

import com.university.util.JdbcUtil;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api/medical")
public class MedicalController {

    private final JdbcUtil db;
    public MedicalController(JdbcUtil db) { this.db = db; }

    @GetMapping("/student/{id}")
    public List<Map<String, Object>> getStudentMedical(@PathVariable int id) {
        return db.query(
            "SELECT * FROM medical_records WHERE student_id=? ORDER BY visit_date DESC", id);
    }

    @GetMapping("/all")
    public List<Map<String, Object>> getAll() {
        return db.query("""
            SELECT mr.*, s.roll_no, s.first_name||' '||s.last_name AS student_name,
                   d.dept_name
            FROM medical_records mr JOIN students s ON mr.student_id=s.student_id
            JOIN departments d ON s.dept_id=d.dept_id
            ORDER BY mr.visit_date DESC
        """);
    }
}
