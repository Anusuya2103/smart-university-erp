package com.university.controller;

import com.university.util.JdbcUtil;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api/academics")
public class AcademicsController {

    private final JdbcUtil db;
    public AcademicsController(JdbcUtil db) { this.db = db; }

    @GetMapping("/cgpa/{id}")
    public ResponseEntity<?> getCgpa(@PathVariable int id) {
        return db.queryOne("SELECT * FROM vw_student_cgpa WHERE student_id=?", id)
            .map(cgpa -> {
                // Get graduation requirement
                db.queryOne("""
                    SELECT gr.* FROM graduation_requirements gr
                    JOIN students s ON s.dept_id=gr.dept_id
                    WHERE s.student_id=? AND gr.regulation_year='R2021'
                """, id).ifPresent(req -> {
                    cgpa.put("required_credits", req.get("total_credits"));
                    long earned = cgpa.get("credits_earned") != null ? ((Number) cgpa.get("credits_earned")).longValue() : 0;
                    long required = ((Number) req.get("total_credits")).longValue();
                    cgpa.put("credits_remaining", required - earned);
                });
                return ResponseEntity.ok(cgpa);
            })
            .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/sem-performance/{id}")
    public List<Map<String, Object>> getSemPerformance(@PathVariable int id) {
        return db.query("""
            SELECT sp.*, s.roll_no FROM vw_sem_performance sp
            JOIN students s ON sp.student_id=s.student_id
            WHERE sp.student_id=? ORDER BY sp.semester
        """, id);
    }

    @GetMapping("/internal-marks/{id}")
    public List<Map<String, Object>> getInternalMarks(
            @PathVariable int id,
            @RequestParam(required = false) Integer semester) {
        if (semester != null) {
            return db.query("""
                SELECT im.*, c.course_code, c.course_name, c.credits
                FROM internal_marks im JOIN courses c ON im.course_id=c.course_id
                WHERE im.student_id=? AND im.semester=?
                ORDER BY c.course_code
            """, id, semester);
        }
        return db.query("""
            SELECT im.*, c.course_code, c.course_name, c.credits
            FROM internal_marks im JOIN courses c ON im.course_id=c.course_id
            WHERE im.student_id=? ORDER BY im.semester, c.course_code
        """, id);
    }

    @GetMapping("/arrears/{id}")
    public List<Map<String, Object>> getArrears(@PathVariable int id) {
        return db.query("""
            SELECT a.*, c.course_code, c.course_name, c.credits
            FROM arrears a JOIN courses c ON a.course_id=c.course_id
            WHERE a.student_id=? ORDER BY a.cleared, a.failed_semester
        """, id);
    }

    @GetMapping("/full-transcript/{id}")
    public List<Map<String, Object>> getFullTranscript(@PathVariable int id) {
        return db.query("""
            SELECT er.semester, er.academic_year, c.course_code, c.course_name,
                   c.credits, c.course_type,
                   im.cia1_marks, im.cia2_marks, im.cia3_marks,
                   im.assignment_marks, im.internal_total,
                   er.marks_obtained AS external_marks, er.max_marks,
                   er.grade,
                   CASE er.grade WHEN 'O' THEN 10 WHEN 'A+' THEN 9 WHEN 'A' THEN 8
                       WHEN 'B+' THEN 7 WHEN 'B' THEN 6 WHEN 'C' THEN 5 ELSE 0 END AS grade_point,
                   CASE WHEN er.grade='F' THEN 'FAIL' ELSE 'PASS' END AS result
            FROM exam_results er
            JOIN courses c ON er.course_id=c.course_id
            LEFT JOIN internal_marks im ON im.student_id=er.student_id
                AND im.course_id=er.course_id AND im.semester=er.semester
            WHERE er.student_id=? AND er.exam_type='final'
            ORDER BY er.semester, c.course_code
        """, id);
    }

    @GetMapping("/clubs")
    public List<Map<String, Object>> getAllClubs() {
        return db.query("""
            SELECT cl.*, f.first_name||' '||f.last_name AS coordinator_name,
                   (SELECT COUNT(*) FROM club_memberships cm
                    WHERE cm.club_id=cl.club_id AND cm.is_active=1) AS member_count
            FROM clubs cl LEFT JOIN faculty f ON cl.coordinator_id=f.faculty_id
            WHERE cl.is_active=1 ORDER BY cl.club_type, cl.club_name
        """);
    }

    @GetMapping("/clubs/{studentId}")
    public List<Map<String, Object>> getStudentClubs(@PathVariable int studentId) {
        return db.query("""
            SELECT cm.*, cl.club_name, cl.club_type, cl.description, cl.meeting_schedule,
                   f.first_name||' '||f.last_name AS coordinator_name
            FROM club_memberships cm JOIN clubs cl ON cm.club_id=cl.club_id
            LEFT JOIN faculty f ON cl.coordinator_id=f.faculty_id
            WHERE cm.student_id=? AND cm.is_active=1
            ORDER BY cl.club_type, cl.club_name
        """, studentId);
    }

    @PostMapping("/clubs/join")
    public ResponseEntity<Map<String, Object>> joinClub(@RequestBody Map<String, Object> data) {
        List<Map<String, Object>> existing = db.query(
            "SELECT membership_id FROM club_memberships WHERE club_id=? AND student_id=? AND academic_year=?",
            data.get("club_id"), data.get("student_id"), data.getOrDefault("academic_year", "2025-26")
        );
        if (!existing.isEmpty()) {
            return ResponseEntity.badRequest().body(Map.of("error", "Already a member of this club"));
        }
        db.update("""
            INSERT INTO club_memberships (membership_id,club_id,student_id,role,joined_date,academic_year,is_active)
            VALUES (seq_member_id.NEXTVAL,?,?,'member',SYSDATE,?,1)
        """, data.get("club_id"), data.get("student_id"), data.getOrDefault("academic_year", "2025-26"));
        return ResponseEntity.status(201).body(Map.of("message", "Successfully joined the club"));
    }

    @GetMapping("/graduation-status/{id}")
    public ResponseEntity<?> getGraduationStatus(@PathVariable int id) {
        Optional<Map<String, Object>> cgpaOpt = db.queryOne("SELECT * FROM vw_student_cgpa WHERE student_id=?", id);
        if (cgpaOpt.isEmpty()) return ResponseEntity.notFound().build();
        Map<String, Object> c = cgpaOpt.get();
        Optional<Map<String, Object>> reqOpt = db.queryOne("""
            SELECT gr.* FROM graduation_requirements gr
            JOIN students s ON s.dept_id=gr.dept_id
            WHERE s.student_id=? AND gr.regulation_year='R2021'
        """, id);
        List<Map<String,Object>> feeRows = db.query(
            "SELECT COUNT(*) AS cnt FROM fees WHERE student_id=? AND status IN ('pending','overdue') AND due_date < SYSDATE", id);
        List<Map<String,Object>> libRows = db.query(
            "SELECT COUNT(*) AS cnt FROM library_transactions WHERE student_id=? AND status IN ('issued','overdue') AND due_date < SYSDATE", id);
        long feesDue = feeRows.isEmpty() ? 0 : ((Number) feeRows.get(0).get("cnt")).longValue();
        long libDue = libRows.isEmpty() ? 0 : ((Number) libRows.get(0).get("cnt")).longValue();

        long creditsEarned = c.get("credits_earned") != null ? ((Number) c.get("credits_earned")).longValue() : 0;
        long required = reqOpt.map(r -> ((Number) r.get("total_credits")).longValue()).orElse(160L);
        long arrears = c.get("active_arrears") != null ? ((Number) c.get("active_arrears")).longValue() : 0;
        double cgpa = c.get("cgpa") != null ? ((Number) c.get("cgpa")).doubleValue() : 0.0;

        Map<String, Object> checks = new LinkedHashMap<>();
        checks.put("credits_cleared", creditsEarned >= required);
        checks.put("no_active_arrears", arrears == 0);
        checks.put("cgpa_above_minimum", cgpa >= 5.0);
        checks.put("fees_cleared", feesDue == 0);
        checks.put("library_cleared", libDue == 0);

        boolean eligible = checks.values().stream().allMatch(v -> Boolean.TRUE.equals(v));
        return ResponseEntity.ok(Map.of(
            "student_id", id, "cgpa", cgpa,
            "credits_earned", creditsEarned, "required_credits", required,
            "active_arrears", arrears, "graduation_eligible", eligible, "checks", checks
        ));
    }
}
