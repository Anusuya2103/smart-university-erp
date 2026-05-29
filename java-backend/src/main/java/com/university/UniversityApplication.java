package com.university;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@SpringBootApplication
@RestController
public class UniversityApplication {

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
    public Map<String, Object> health() {
        return Map.of("status", "healthy", "database", "Oracle 21c XE", "backend", "Java Spring Boot");
    }
}
