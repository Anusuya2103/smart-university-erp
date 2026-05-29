package com.university.controller;

import com.university.util.JdbcUtil;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    private final JdbcUtil db;
    public AuthController(JdbcUtil db) { this.db = db; }

    @PostMapping("/login")
    public ResponseEntity<Map<String, Object>> login(@RequestBody Map<String, Object> data) {
        String username = String.valueOf(data.getOrDefault("username", "")).trim();
        String password = String.valueOf(data.getOrDefault("password", "")).trim();

        if (username.isEmpty() || password.isEmpty()) {
            return ResponseEntity.badRequest().body(Map.of("error", "Username and password required"));
        }

        Optional<Map<String, Object>> userOpt = db.queryOne("""
            SELECT * FROM user_credentials
            WHERE username=? AND password_hash=? AND is_active=1
        """, username, password);

        if (userOpt.isEmpty()) {
            return ResponseEntity.status(401).body(Map.of("error", "Invalid credentials"));
        }

        Map<String, Object> user = userOpt.get();
        db.update("UPDATE user_credentials SET last_login=SYSTIMESTAMP WHERE username=?", username);

        String role = (String) user.get("role");
        Object refId = user.get("ref_id");
        Map<String, Object> response = new HashMap<>();
        response.put("success", true);
        response.put("role", role);
        response.put("ref_id", refId);

        if ("student".equals(role) && refId != null) {
            db.queryOne("SELECT first_name||' '||last_name AS name, roll_no, dept_id, semester FROM students WHERE student_id=?",
                ((Number) refId).intValue()).ifPresent(s -> {
                response.put("name", s.get("name"));
                response.put("roll_no", s.get("roll_no"));
                response.put("dept_id", s.get("dept_id"));
                response.put("semester", s.get("semester"));
            });
        } else if (("faculty".equals(role) || "hod".equals(role)) && refId != null) {
            db.queryOne("SELECT first_name||' '||last_name AS name, employee_id, dept_id FROM faculty WHERE faculty_id=?",
                ((Number) refId).intValue()).ifPresent(f -> {
                response.put("name", f.get("name"));
                response.put("employee_id", f.get("employee_id"));
                response.put("dept_id", f.get("dept_id"));
            });
        } else if ("principal".equals(role) && refId != null) {
            db.queryOne("SELECT name FROM college_admin WHERE admin_id=?",
                ((Number) refId).intValue()).ifPresent(a -> response.put("name", a.get("name")));
        } else {
            response.put("name", username);
        }

        return ResponseEntity.ok(response);
    }
}
