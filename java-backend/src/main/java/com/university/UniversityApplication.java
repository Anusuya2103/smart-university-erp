package com.university;

import com.university.util.JdbcUtil;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@SpringBootApplication
@RestController
public class UniversityApplication {

    private final JdbcUtil db;

    public UniversityApplication(JdbcUtil db) { this.db = db; }

    public static void main(String[] args) {
        SpringApplication.run(UniversityApplication.class, args);
    }

    @GetMapping("/")
    public Map<String, Object> index() {
        return Map.of(
            "message", "University Management System API is running",
            "status", "running",
            "version", "2.0.0",
            "backend", "Spring Boot + Oracle JDBC"
        );
    }

    @GetMapping("/api/health")
    public ResponseEntity<Map<String, Object>> health() {
        try {
            db.query("SELECT 1 FROM DUAL");
            return ResponseEntity.ok(Map.of(
                "status", "healthy",
                "database", "connected",
                "backend", "Spring Boot + Oracle JDBC"
            ));
        } catch (Exception e) {
            return ResponseEntity.status(503).body(Map.of(
                "status", "degraded",
                "database", "unavailable",
                "backend", "Spring Boot"
            ));
        }
    }
}
