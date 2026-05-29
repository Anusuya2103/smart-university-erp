package com.university.controller;

import com.university.util.JdbcUtil;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api/transfers")
public class TransferController {

    private final JdbcUtil db;
    public TransferController(JdbcUtil db) { this.db = db; }

    @GetMapping("/")
    public List<Map<String, Object>> getAll() {
        return db.query("""
            SELECT st.*, s.first_name||' '||s.last_name AS student_name,
                   s.roll_no, d.dept_name,
                   f.first_name||' '||f.last_name AS approved_by_name
            FROM student_transfers st JOIN students s ON st.student_id=s.student_id
            JOIN departments d ON s.dept_id=d.dept_id
            LEFT JOIN faculty f ON st.approved_by=f.faculty_id
            ORDER BY st.transfer_date DESC
        """);
    }

    @GetMapping("/student/{id}")
    public List<Map<String, Object>> getStudentTransfer(@PathVariable int id) {
        return db.query("""
            SELECT st.*, f.first_name||' '||f.last_name AS approved_by_name
            FROM student_transfers st LEFT JOIN faculty f ON st.approved_by=f.faculty_id
            WHERE st.student_id=?
        """, id);
    }
}
