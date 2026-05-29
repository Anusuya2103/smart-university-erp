package com.university.controller;

import com.university.util.JdbcUtil;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api/counselling")
public class CounsellingController {

    private final JdbcUtil db;
    public CounsellingController(JdbcUtil db) { this.db = db; }

    // ── ADMISSION COUNSELLING ──────────────────────────────────────────────

    @GetMapping("/seat-matrix")
    public List<Map<String, Object>> getSeatMatrix(@RequestParam(defaultValue = "2025-26") String year) {
        return db.query("""
            SELECT sm.*, d.dept_name, d.dept_code FROM seat_matrix sm
            JOIN departments d ON sm.dept_id=d.dept_id
            WHERE sm.academic_year=? ORDER BY d.dept_name
        """, year);
    }

    @GetMapping("/rounds")
    public List<Map<String, Object>> getRounds(@RequestParam(defaultValue = "2025-26") String year) {
        return db.query("""
            SELECT cr.*,
                   (SELECT COUNT(*) FROM seat_allotments sa WHERE sa.round_id=cr.round_id) AS allotments_count
            FROM counselling_rounds cr WHERE cr.academic_year=?
            ORDER BY cr.quota_type, cr.round_no
        """, year);
    }

    @GetMapping("/applications")
    public List<Map<String, Object>> getApplications(
            @RequestParam(required = false) String quota,
            @RequestParam(required = false) String status) {
        StringBuilder sql = new StringBuilder("""
            SELECT aa.*, d1.dept_name AS first_choice_name, d2.dept_name AS allotted_dept_name
            FROM admission_applications aa
            LEFT JOIN departments d1 ON aa.first_choice_dept=d1.dept_id
            LEFT JOIN departments d2 ON aa.allotted_dept=d2.dept_id WHERE 1=1
        """);
        List<Object> params = new ArrayList<>();
        if (quota != null) { sql.append(" AND aa.quota_type=?"); params.add(quota); }
        if (status != null) { sql.append(" AND aa.status=?"); params.add(status); }
        sql.append(" ORDER BY aa.tnea_rank NULLS LAST, aa.hsc_percentage DESC");
        return db.query(sql.toString(), params.toArray());
    }

    @GetMapping("/summary")
    public Map<String, Object> getSummary() {
        Map<String, Object> summary = db.queryOne("""
            SELECT COUNT(*) AS total_applications,
                   SUM(CASE WHEN status='admitted' THEN 1 ELSE 0 END) AS admitted,
                   SUM(CASE WHEN quota_type='govt_tnea' THEN 1 ELSE 0 END) AS govt_quota,
                   SUM(CASE WHEN quota_type='management' THEN 1 ELSE 0 END) AS mgmt_quota,
                   SUM(CASE WHEN quota_type='nri' THEN 1 ELSE 0 END) AS nri_quota,
                   SUM(CASE WHEN quota_type='sports' THEN 1 ELSE 0 END) AS sports_quota,
                   ROUND(AVG(hsc_percentage),2) AS avg_hsc_pct,
                   MIN(tnea_rank) AS best_rank, MAX(tnea_rank) AS last_rank
            FROM admission_applications
        """).orElse(Map.of());
        List<Map<String, Object>> deptBreakdown = db.query("""
            SELECT d.dept_name, d.dept_code, COUNT(aa.application_id) AS admitted,
                   SUM(CASE WHEN aa.quota_type='govt_tnea' THEN 1 ELSE 0 END) AS govt,
                   SUM(CASE WHEN aa.quota_type='management' THEN 1 ELSE 0 END) AS mgmt,
                   ROUND(AVG(aa.hsc_percentage),2) AS avg_pct, MIN(aa.tnea_rank) AS cutoff_rank
            FROM admission_applications aa JOIN departments d ON aa.allotted_dept=d.dept_id
            WHERE aa.status='admitted'
            GROUP BY d.dept_id, d.dept_name, d.dept_code ORDER BY d.dept_name
        """);
        Map<String, Object> result = new HashMap<>(summary);
        result.put("dept_breakdown", deptBreakdown);
        return result;
    }

    @GetMapping("/student/{id}/admission")
    public ResponseEntity<?> getStudentAdmission(@PathVariable int id) {
        return db.queryOne("""
            SELECT aa.*, d1.dept_name AS first_choice_name, d2.dept_name AS allotted_dept_name,
                   cr.round_name, sa.fee_amount, sa.allotment_status
            FROM admission_applications aa
            LEFT JOIN departments d1 ON aa.first_choice_dept=d1.dept_id
            LEFT JOIN departments d2 ON aa.allotted_dept=d2.dept_id
            LEFT JOIN seat_allotments sa ON sa.application_id=aa.application_id
            LEFT JOIN counselling_rounds cr ON sa.round_id=cr.round_id
            WHERE aa.student_id=?
        """, id).map(app -> {
            List<Map<String, Object>> docs = db.query(
                "SELECT * FROM document_verification WHERE application_id=?", app.get("application_id"));
            app.put("documents", docs);
            return ResponseEntity.ok(app);
        }).orElse(ResponseEntity.notFound().build());
    }

    // ── ACADEMIC COUNSELLING ───────────────────────────────────────────────

    @GetMapping("/academic/all")
    public List<Map<String, Object>> getAllAcademic() {
        return db.query("""
            SELECT ac.*, f.first_name||' '||f.last_name AS counsellor_name,
                   s.first_name||' '||s.last_name AS student_name, s.roll_no, d.dept_name
            FROM academic_counselling ac JOIN faculty f ON ac.counsellor_id=f.faculty_id
            JOIN students s ON ac.student_id=s.student_id
            JOIN departments d ON s.dept_id=d.dept_id
            ORDER BY ac.session_date DESC
        """);
    }

    @GetMapping("/academic/student/{id}")
    public List<Map<String, Object>> getStudentAcademic(@PathVariable int id) {
        return db.query("""
            SELECT ac.*, f.first_name||' '||f.last_name AS counsellor_name
            FROM academic_counselling ac JOIN faculty f ON ac.counsellor_id=f.faculty_id
            WHERE ac.student_id=? ORDER BY ac.session_date DESC
        """, id);
    }

    @PostMapping("/academic")
    public ResponseEntity<Map<String, Object>> addAcademicSession(@RequestBody Map<String, Object> data) {
        db.update("""
            INSERT INTO academic_counselling
            (session_id,student_id,counsellor_id,session_date,session_type,concern,
             action_taken,follow_up_date,parent_informed,status)
            VALUES (seq_session_id.NEXTVAL,?,?,TO_DATE(?,'YYYY-MM-DD'),?,?,?,TO_DATE(?,'YYYY-MM-DD'),?,?)
        """,
            data.get("student_id"), data.getOrDefault("counsellor_id", 201),
            data.get("session_date"), data.get("session_type"), data.get("concern"),
            data.get("action_taken"), data.get("follow_up_date"),
            data.getOrDefault("parent_informed", 0), data.getOrDefault("status", "open")
        );
        return ResponseEntity.status(201).body(Map.of("message", "Academic counselling session recorded"));
    }
}
