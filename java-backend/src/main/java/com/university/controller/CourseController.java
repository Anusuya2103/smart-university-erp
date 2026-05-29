package com.university.controller;

import com.university.util.JdbcUtil;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api/courses")
public class CourseController {

    private final JdbcUtil db;
    public CourseController(JdbcUtil db) { this.db = db; }

    @GetMapping("/")
    public List<Map<String, Object>> getAllCourses() {
        return db.query("""
            SELECT c.*, d.dept_name FROM courses c
            LEFT JOIN departments d ON c.dept_id = d.dept_id
            ORDER BY c.dept_id, c.semester, c.course_code
        """);
    }

    @GetMapping("/{id}")
    public ResponseEntity<?> getCourse(@PathVariable int id) {
        return db.queryOne("""
            SELECT c.*, d.dept_name FROM courses c
            LEFT JOIN departments d ON c.dept_id = d.dept_id
            WHERE c.course_id = ?
        """, id)
        .map(ResponseEntity::ok)
        .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/{id}/students")
    public List<Map<String, Object>> getCourseStudents(@PathVariable int id) {
        return db.query("""
            SELECT s.student_id, s.roll_no, s.first_name, s.last_name,
                   s.email, s.semester, e.enroll_date, e.status
            FROM enrollments e JOIN students s ON e.student_id = s.student_id
            WHERE e.course_id = ? ORDER BY s.roll_no
        """, id);
    }

    @PostMapping("/")
    public ResponseEntity<Map<String, Object>> addCourse(@RequestBody Map<String, Object> data) {
        long courseId = db.nextVal("seq_course_id");
        db.update("""
            INSERT INTO courses (course_id, course_code, course_name, dept_id, credits,
                semester, course_type, max_students)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?)
        """,
            courseId, data.get("course_code"), data.get("course_name"), data.get("dept_id"),
            data.get("credits"), data.get("semester"), data.get("course_type"), data.get("max_students")
        );
        return ResponseEntity.status(201).body(Map.of("message", "Course added", "course_id", courseId));
    }
}
