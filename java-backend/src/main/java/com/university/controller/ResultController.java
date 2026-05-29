package com.university.controller;

import com.university.util.JdbcUtil;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api/results")
public class ResultController {

    private final JdbcUtil db;
    public ResultController(JdbcUtil db) { this.db = db; }

    @GetMapping("/student/{id}")
    public List<Map<String, Object>> getStudentResults(@PathVariable int id) {
        return db.query("""
            SELECT er.*, c.course_code, c.course_name, c.credits
            FROM exam_results er JOIN courses c ON er.course_id = c.course_id
            WHERE er.student_id = ?
            ORDER BY er.semester, er.exam_date DESC
        """, id);
    }

    @PostMapping("/")
    public ResponseEntity<Map<String, Object>> addResult(@RequestBody Map<String, Object> data) {
        long resultId = db.nextVal("seq_result_id");
        db.update("""
            INSERT INTO exam_results (result_id, student_id, course_id, exam_type,
                marks_obtained, max_marks, semester, academic_year, exam_date)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, TO_DATE(?, 'YYYY-MM-DD'))
        """,
            resultId, data.get("student_id"), data.get("course_id"), data.get("exam_type"),
            data.get("marks_obtained"), data.get("max_marks"), data.get("semester"),
            data.get("academic_year"), data.get("exam_date")
        );
        return ResponseEntity.status(201).body(Map.of(
            "message", "Result added. Grade auto-assigned by Oracle trigger.",
            "result_id", resultId
        ));
    }

    @GetMapping("/toppers")
    public List<Map<String, Object>> getToppers(@RequestParam(required = false) String year) {
        if (year != null && !year.isEmpty()) {
            return db.query("""
                SELECT * FROM vw_topper_list WHERE academic_year = ?
                ORDER BY course_code
            """, year);
        }
        return db.query("SELECT * FROM vw_topper_list ORDER BY academic_year DESC, course_code");
    }

    @PutMapping("/{id}")
    public ResponseEntity<Map<String, Object>> updateResult(
            @PathVariable int id, @RequestBody Map<String, Object> data) {
        int rows = db.update("""
            UPDATE exam_results SET marks_obtained=?, exam_date=TO_DATE(?,'YYYY-MM-DD')
            WHERE result_id=?
        """, data.get("marks_obtained"), data.get("exam_date"), id);
        if (rows == 0) return ResponseEntity.notFound().build();
        return ResponseEntity.ok(Map.of("message", "Result updated"));
    }
}
