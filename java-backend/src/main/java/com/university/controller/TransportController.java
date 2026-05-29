package com.university.controller;

import com.university.util.JdbcUtil;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api/transport")
public class TransportController {

    private final JdbcUtil db;
    public TransportController(JdbcUtil db) { this.db = db; }

    @GetMapping("/routes")
    public List<Map<String, Object>> getRoutes() {
        return db.query("SELECT * FROM bus_routes WHERE is_active=1 ORDER BY route_no");
    }

    @GetMapping("/student/{id}")
    public Map<String, Object> getStudentBus(@PathVariable int id) {
        return db.queryOne("""
            SELECT ba.*, br.route_name, br.route_no, br.departure_time,
                   br.arrival_time, br.stops, br.driver_name, br.vehicle_no
            FROM bus_allocations ba JOIN bus_routes br ON ba.route_id=br.route_id
            WHERE ba.student_id=? AND ba.status='active'
        """, id).orElse(Map.of());
    }

    @GetMapping("/all-allocations")
    public List<Map<String, Object>> getAllAllocations() {
        return db.query("""
            SELECT ba.*, s.roll_no, s.first_name||' '||s.last_name AS student_name,
                   d.dept_name, br.route_name, br.route_no
            FROM bus_allocations ba JOIN students s ON ba.student_id=s.student_id
            JOIN departments d ON s.dept_id=d.dept_id
            JOIN bus_routes br ON ba.route_id=br.route_id
            WHERE ba.status='active' ORDER BY br.route_no, s.roll_no
        """);
    }
}
