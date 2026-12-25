package com.university.controller;

import com.university.util.JdbcUtil;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.context.SecurityContext;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.web.context.HttpSessionSecurityContextRepository;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    private final JdbcUtil db;
    private final BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();

    public AuthController(JdbcUtil db) { this.db = db; }

    @PostMapping("/login")
    public ResponseEntity<Map<String, Object>> login(@RequestBody Map<String, Object> data,
                                                      HttpServletRequest request) {
        String username = String.valueOf(data.getOrDefault("username", "")).trim();
        String password = String.valueOf(data.getOrDefault("password", "")).trim();

        if (username.isEmpty() || password.isEmpty()) {
            return ResponseEntity.badRequest().body(Map.of("error", "Username and password required"));
        }

        Optional<Map<String, Object>> userOpt;
        try {
            userOpt = db.queryOne("""
                SELECT * FROM user_credentials
                WHERE username=? AND is_active=1
            """, username);
        } catch (Exception e) {
            return ResponseEntity.status(503).body(Map.of("error", "Authentication service temporarily unavailable"));
        }

        if (userOpt.isEmpty()) {
            return ResponseEntity.status(401).body(Map.of("error", "Invalid credentials"));
        }

        Map<String, Object> user = userOpt.get();
        String storedPassword = String.valueOf(user.get("password_hash") == null ? "" : user.get("password_hash"));

        boolean matches;
        if (storedPassword.startsWith("$2")) {
            matches = passwordEncoder.matches(password, storedPassword);
        } else {
            // One-time compatibility path for existing demo databases.
            matches = storedPassword.equals(password);
            if (matches) {
                db.update("UPDATE user_credentials SET password_hash=? WHERE username=?",
                        passwordEncoder.encode(password), username);
            }
        }

        if (!matches) {
            return ResponseEntity.status(401).body(Map.of("error", "Invalid credentials"));
        }

        db.update("UPDATE user_credentials SET last_login=SYSTIMESTAMP WHERE username=?", username);

        String role = String.valueOf(user.get("role"));
        Object refId = user.get("ref_id");
        Map<String, Object> response = new HashMap<>();
        response.put("success", true);
        response.put("role", role);
        response.put("ref_id", refId);

        if ("student".equals(role)) {
            Optional<Map<String, Object>> student = db.queryOne("""
                SELECT student_id, first_name||' '||last_name AS name, roll_no, dept_id, semester
                FROM students
                WHERE roll_no=? OR student_id=?
            """, username, ((Number) refId).intValue());
            student.ifPresent(s -> {
                response.put("ref_id", s.get("student_id"));
                response.put("name", s.get("name"));
                response.put("roll_no", s.get("roll_no"));
                response.put("dept_id", s.get("dept_id"));
                response.put("semester", s.get("semester"));
            });
        } else if (("faculty".equals(role) || "hod".equals(role))) {
            db.queryOne("""
                SELECT faculty_id, first_name||' '||last_name AS name, employee_id, dept_id
                FROM faculty
                WHERE employee_id=? OR faculty_id=?
            """, username, ((Number) refId).intValue()).ifPresent(f -> {
                response.put("ref_id", f.get("faculty_id"));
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

        var authorities = List.of(new SimpleGrantedAuthority("ROLE_" + role.toUpperCase(Locale.ROOT)));
        var authentication = new UsernamePasswordAuthenticationToken(username, null, authorities);
        SecurityContext context = SecurityContextHolder.createEmptyContext();
        context.setAuthentication(authentication);
        SecurityContextHolder.setContext(context);

        HttpSession session = request.getSession(true);
        session.setAttribute(HttpSessionSecurityContextRepository.SPRING_SECURITY_CONTEXT_KEY, context);

        return ResponseEntity.ok(response);
    }

    @PostMapping("/logout")
    public ResponseEntity<Map<String, Object>> logout(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        SecurityContextHolder.clearContext();
        return ResponseEntity.ok(Map.of("success", true));
    }

    @GetMapping("/me")
    public ResponseEntity<Map<String, Object>> me() {
        var authentication = SecurityContextHolder.getContext().getAuthentication();
        if (authentication == null || !authentication.isAuthenticated()
                || "anonymousUser".equals(authentication.getPrincipal())) {
            return ResponseEntity.status(401).body(Map.of("error", "Authentication required"));
        }

        String username = String.valueOf(authentication.getPrincipal());
        Optional<Map<String, Object>> userOpt = db.queryOne("""
            SELECT role, ref_id FROM user_credentials
            WHERE username=? AND is_active=1
        """, username);
        if (userOpt.isEmpty()) {
            return ResponseEntity.status(401).body(Map.of("error", "Authentication required"));
        }

        Map<String, Object> user = userOpt.get();
        Map<String, Object> response = new HashMap<>();
        response.put("authenticated", true);
        response.put("username", username);
        response.put("role", user.get("role"));
        response.put("ref_id", user.get("ref_id"));

        String role = String.valueOf(user.get("role"));
        if ("student".equals(role)) {
            db.queryOne("""
                SELECT student_id, first_name||' '||last_name AS name, roll_no, dept_id, semester
                FROM students WHERE roll_no=? OR student_id=?
            """, username, ((Number) user.get("ref_id")).intValue()).ifPresent(profile -> {
                response.put("ref_id", profile.get("student_id"));
                response.put("name", profile.get("name"));
                response.put("roll_no", profile.get("roll_no"));
                response.put("dept_id", profile.get("dept_id"));
                response.put("semester", profile.get("semester"));
            });
        } else if ("faculty".equals(role) || "hod".equals(role)) {
            db.queryOne("""
                SELECT faculty_id, first_name||' '||last_name AS name, employee_id, dept_id
                FROM faculty WHERE employee_id=? OR faculty_id=?
            """, username, ((Number) user.get("ref_id")).intValue()).ifPresent(profile -> {
                response.put("ref_id", profile.get("faculty_id"));
                response.put("name", profile.get("name"));
                response.put("employee_id", profile.get("employee_id"));
                response.put("dept_id", profile.get("dept_id"));
            });
        }
        return ResponseEntity.ok(response);
    }
}
