package com.university.controller;

import com.university.util.JdbcUtil;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.*;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.RestTemplate;
import java.util.*;

/**
 * AI Controller - proxies to Python AI microservice (port 5001)
 * for risk prediction and chatbot. Falls back to rule-based
 * logic if AI service is unavailable.
 */
@RestController
@RequestMapping("/api/ai")
public class AiController {

    private final JdbcUtil db;
    private final RestTemplate restTemplate = new RestTemplate();
    private final String aiServiceUrl;

    public AiController(JdbcUtil db, @Value("${ai.service.url:http://localhost:5001}") String aiServiceUrl) {
        this.db = db;
        this.aiServiceUrl = aiServiceUrl;
    }

    @GetMapping("/predict/{studentId}")
    public ResponseEntity<?> predictRisk(@PathVariable int studentId) {
        try {
            return ResponseEntity.ok(
                restTemplate.getForObject(aiServiceUrl + "/api/ai/predict/" + studentId, Map.class));
        } catch (Exception e) {
            return ResponseEntity.ok(ruleBasedRisk(studentId));
        }
    }

    @GetMapping("/predict/all")
    public ResponseEntity<?> predictAll() {
        try {
            return ResponseEntity.ok(
                restTemplate.getForObject(aiServiceUrl + "/api/ai/predict/all", List.class));
        } catch (Exception e) {
            return ResponseEntity.ok(ruleBasedRiskAll());
        }
    }

    @PostMapping("/chat")
    public ResponseEntity<?> chat(@RequestBody Map<String, Object> data) {
        try {
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            HttpEntity<Map<String, Object>> request = new HttpEntity<>(data, headers);
            return ResponseEntity.ok(
                restTemplate.postForObject(aiServiceUrl + "/api/ai/chat", request, Map.class));
        } catch (Exception e) {
            return ResponseEntity.ok(Map.of(
                "response", "AI service unavailable. Start the Python AI service.",
                "intent_detected", false
            ));
        }
    }

    @GetMapping("/summary/{studentId}")
    public ResponseEntity<?> summary(@PathVariable int studentId) {
        try {
            return ResponseEntity.ok(
                restTemplate.getForObject(aiServiceUrl + "/api/ai/summary/" + studentId, Map.class));
        } catch (Exception e) {
            return ResponseEntity.ok(ruleBasedRisk(studentId));
        }
    }

    /** Rule-based fallback when Python AI service is down */
    private Map<String, Object> ruleBasedRisk(int studentId) {
        Optional<Map<String, Object>> data = db.queryOne("""
            SELECT s.semester,
                   (SELECT ROUND(AVG(er.marks_obtained),2) FROM exam_results er
                    WHERE er.student_id=s.student_id AND er.exam_type='final') AS avg_marks,
                   (SELECT COUNT(*) FROM exam_results er
                    WHERE er.student_id=s.student_id AND er.grade='F') AS fail_count,
                   (SELECT ROUND(SUM(CASE WHEN a.is_present=1 THEN 1 ELSE 0 END)*100.0/NULLIF(COUNT(*),0),2)
                    FROM attendance a WHERE a.student_id=s.student_id) AS attendance_pct,
                   (SELECT COUNT(*) FROM fees f WHERE f.student_id=s.student_id
                    AND f.status IN ('pending','overdue') AND f.due_date < SYSDATE) AS overdue_fees
            FROM students s WHERE s.student_id=?
        """, studentId);

        if (data.isEmpty()) return Map.of("error", "Student not found");
        Map<String, Object> d = data.get();
        double att = d.get("attendance_pct") != null ? ((Number) d.get("attendance_pct")).doubleValue() : 100;
        double marks = d.get("avg_marks") != null ? ((Number) d.get("avg_marks")).doubleValue() : 100;
        long fails = d.get("fail_count") != null ? ((Number) d.get("fail_count")).longValue() : 0;
        long fees = d.get("overdue_fees") != null ? ((Number) d.get("overdue_fees")).longValue() : 0;

        double score = 0;
        if (att < 75) score += 30;
        if (marks < 50) score += 30;
        if (fails > 0) score += fails * 15;
        if (fees > 0) score += fees * 5;
        score = Math.min(score, 100);

        String level = score >= 70 ? "High" : score >= 40 ? "Medium" : "Low";
        List<String> factors = new ArrayList<>();
        if (att < 75) factors.add("Low attendance (" + att + "%)");
        if (marks < 50) factors.add("Low average marks (" + marks + "%)");
        if (fails > 0) factors.add(fails + " failed subject(s)");
        if (fees > 0) factors.add(fees + " overdue fee(s)");
        if (factors.isEmpty()) factors.add("Good academic standing");

        return Map.of(
            "student_id", studentId, "at_risk", score >= 40,
            "risk_level", level, "risk_score", Math.round(score * 10.0) / 10.0,
            "factors", factors, "source", "rule_based_fallback"
        );
    }

    private List<Map<String, Object>> ruleBasedRiskAll() {
        List<Map<String, Object>> students = db.query("""
            SELECT s.student_id, s.roll_no, s.first_name||' '||s.last_name AS student_name,
                   d.dept_name, s.semester
            FROM students s JOIN departments d ON s.dept_id=d.dept_id
            WHERE s.status='active' ORDER BY s.student_id
        """);
        List<Map<String, Object>> results = new ArrayList<>();
        for (Map<String, Object> s : students) {
            int id = ((Number) s.get("student_id")).intValue();
            Map<String, Object> risk = ruleBasedRisk(id);
            Map<String, Object> combined = new HashMap<>(s);
            combined.putAll(risk);
            results.add(combined);
        }
        results.sort((a, b) -> Double.compare(
            ((Number) b.getOrDefault("risk_score", 0)).doubleValue(),
            ((Number) a.getOrDefault("risk_score", 0)).doubleValue()
        ));
        return results;
    }
}
