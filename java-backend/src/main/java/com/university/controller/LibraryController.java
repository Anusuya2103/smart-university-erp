package com.university.controller;

import com.university.util.JdbcUtil;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api/library")
public class LibraryController {

    private final JdbcUtil db;
    public LibraryController(JdbcUtil db) { this.db = db; }

    @GetMapping("/student/{id}")
    public List<Map<String, Object>> getStudentBooks(@PathVariable int id) {
        return db.query(
            "SELECT * FROM library_transactions WHERE student_id=? ORDER BY issue_date DESC", id);
    }

    @GetMapping("/overdue")
    public List<Map<String, Object>> getOverdue() {
        return db.query("""
            SELECT lt.*, s.first_name||' '||s.last_name AS student_name,
                   s.roll_no, d.dept_name,
                   TRUNC(SYSDATE - lt.due_date) AS days_overdue
            FROM library_transactions lt
            JOIN students s ON lt.student_id=s.student_id
            JOIN departments d ON s.dept_id=d.dept_id
            WHERE lt.status IN ('overdue','issued') AND lt.due_date < SYSDATE
            ORDER BY days_overdue DESC
        """);
    }

    @GetMapping("/all")
    public List<Map<String, Object>> getAll() {
        return db.query("""
            SELECT lt.*, s.first_name||' '||s.last_name AS student_name, s.roll_no
            FROM library_transactions lt JOIN students s ON lt.student_id=s.student_id
            ORDER BY lt.issue_date DESC
        """);
    }
}
