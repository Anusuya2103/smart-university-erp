package com.university.util;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;
import java.util.*;

/**
 * JDBC Utility - wraps JdbcTemplate for convenient query execution.
 * All queries return List<Map<String,Object>> for easy JSON serialization.
 */
@Component
public class JdbcUtil {

    private final JdbcTemplate jdbc;

    public JdbcUtil(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    /** Execute SELECT query, returns list of row maps */
    public List<Map<String, Object>> query(String sql, Object... params) {
        return jdbc.queryForList(sql, params);
    }

    /** Execute SELECT expecting single row */
    public Optional<Map<String, Object>> queryOne(String sql, Object... params) {
        List<Map<String, Object>> rows = jdbc.queryForList(sql, params);
        return rows.isEmpty() ? Optional.empty() : Optional.of(rows.get(0));
    }

    /** Execute INSERT/UPDATE/DELETE, returns affected rows */
    public int update(String sql, Object... params) {
        return jdbc.update(sql, params);
    }

    /** Get next sequence value */
    public long nextVal(String sequenceName) {
        Long val = jdbc.queryForObject("SELECT " + sequenceName + ".NEXTVAL FROM dual", Long.class);
        return val != null ? val : 0L;
    }

    /** Get JdbcTemplate for advanced operations */
    public JdbcTemplate getJdbc() {
        return jdbc;
    }
}
