package com.university.controller;

import com.university.util.JdbcUtil;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api/events")
public class EventController {

    private final JdbcUtil db;
    public EventController(JdbcUtil db) { this.db = db; }

    @GetMapping("/")
    public List<Map<String, Object>> getAll() {
        return db.query("""
            SELECT e.*,
                   (SELECT COUNT(*) FROM event_registrations er WHERE er.event_id=e.event_id) AS registered_count
            FROM events e ORDER BY e.event_date DESC
        """);
    }

    @PostMapping("/{id}/register")
    public ResponseEntity<Map<String, Object>> register(
            @PathVariable int id, @RequestBody Map<String, Object> data) {
        int studentId = ((Number) data.get("student_id")).intValue();
        List<Map<String, Object>> existing = db.query(
            "SELECT reg_id FROM event_registrations WHERE event_id=? AND student_id=?", id, studentId);
        if (!existing.isEmpty()) {
            return ResponseEntity.badRequest().body(Map.of("error", "Already registered for this event"));
        }
        db.update(
            "INSERT INTO event_registrations VALUES (seq_event_reg_id.NEXTVAL,?,?,SYSTIMESTAMP,'registered')",
            id, studentId);
        return ResponseEntity.status(201).body(Map.of("message", "Registered successfully"));
    }

    @GetMapping("/student/{id}")
    public List<Map<String, Object>> getStudentEvents(@PathVariable int id) {
        return db.query("""
            SELECT e.*, er.registered_at, er.status AS reg_status
            FROM event_registrations er JOIN events e ON er.event_id=e.event_id
            WHERE er.student_id=? ORDER BY e.event_date DESC
        """, id);
    }

    @GetMapping("/notifications")
    public List<Map<String, Object>> getNotifications(@RequestParam(defaultValue = "all") String role) {
        return db.query("""
            SELECT * FROM notifications
            WHERE (target_role=? OR target_role='all') AND is_active=1
            ORDER BY created_at DESC
        """, role);
    }
}
