package com.university.controller;

import com.university.util.JdbcUtil;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api/fees")
public class FeeController {

    private final JdbcUtil db;
    public FeeController(JdbcUtil db) { this.db = db; }

    @GetMapping("/student/{id}")
    public List<Map<String, Object>> getStudentFees(@PathVariable int id) {
        return db.query("""
            SELECT f.*, s.roll_no, s.first_name||' '||s.last_name AS student_name
            FROM fees f JOIN students s ON f.student_id = s.student_id
            WHERE f.student_id = ? ORDER BY f.due_date DESC
        """, id);
    }

    @GetMapping("/defaulters")
    public List<Map<String, Object>> getDefaulters(@RequestParam(required = false) String year) {
        if (year != null && !year.isEmpty()) {
            return db.query("""
                SELECT f.*, s.roll_no, s.first_name||' '||s.last_name AS student_name,
                       d.dept_name, TRUNC(SYSDATE - f.due_date) AS days_overdue
                FROM fees f JOIN students s ON f.student_id = s.student_id
                JOIN departments d ON s.dept_id = d.dept_id
                WHERE f.academic_year = ? AND f.status IN ('pending','overdue')
                AND f.due_date < SYSDATE ORDER BY days_overdue DESC
            """, year);
        }
        return db.query("""
            SELECT f.*, s.roll_no, s.first_name||' '||s.last_name AS student_name,
                   d.dept_name, TRUNC(SYSDATE - f.due_date) AS days_overdue
            FROM fees f JOIN students s ON f.student_id = s.student_id
            JOIN departments d ON s.dept_id = d.dept_id
            WHERE f.status IN ('pending','overdue') AND f.due_date < SYSDATE
            ORDER BY days_overdue DESC
        """);
    }

    @PutMapping("/{id}/pay")
    public ResponseEntity<Map<String, Object>> markPaid(@PathVariable int id) {
        int rows = db.update(
            "UPDATE fees SET status='paid', paid_date=SYSDATE WHERE fee_id=?", id);
        if (rows == 0) return ResponseEntity.notFound().build();
        return ResponseEntity.ok(Map.of("message", "Fee marked as paid"));
    }

    @PostMapping("/")
    public ResponseEntity<Map<String, Object>> addFee(@RequestBody Map<String, Object> data) {
        long feeId = db.nextVal("seq_fee_id");
        db.update("""
            INSERT INTO fees (fee_id, student_id, fee_type, amount, due_date, status, academic_year)
            VALUES (?, ?, ?, ?, TO_DATE(?,'YYYY-MM-DD'), ?, ?)
        """,
            feeId, data.get("student_id"), data.get("fee_type"), data.get("amount"),
            data.get("due_date"), data.getOrDefault("status", "pending"), data.get("academic_year")
        );
        return ResponseEntity.status(201).body(Map.of("message", "Fee record added", "fee_id", feeId));
    }
}
