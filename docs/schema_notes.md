# Schema Notes - Oracle vs MySQL Syntax Differences

## Key Differences

| Feature | MySQL | Oracle |
|---------|-------|--------|
| String Type | VARCHAR | VARCHAR2 |
| Integer Type | INT, INTEGER | NUMBER |
| Current Date | NOW() | SYSDATE |
| Current Timestamp | NOW(), CURRENT_TIMESTAMP | SYSTIMESTAMP |
| Auto Increment | AUTO_INCREMENT | SEQUENCE |
| Null Coalescing | IFNULL(), COALESCE() | NVL(), COALESCE() |
| String Concatenation | CONCAT() or + | \|\| |
| Limit Rows | LIMIT n | FETCH FIRST n ROWS ONLY |
| Boolean | TINYINT(1) | NUMBER(1) |
| Text/Large Text | TEXT | CLOB |

## Run Order for SQL Files

Execute the SQL files in this exact order:

1. `database/schema/01_create_user.sql` - Create database user
2. `database/schema/02_create_tables.sql` - Create all 11 tables
3. `database/schema/03_sequences.sql` - Create sequences for auto-increment
4. `database/schema/04_indexes.sql` - Create indexes for performance

5. `database/views/student_report_card.sql` - Create views
6. `database/views/topper_list.sql`
7. `database/views/dept_summary.sql`

8. `database/procedures/calculate_cgpa.sql` - Create procedures
9. `database/procedures/generate_marksheet.sql`
10. `database/procedures/fee_defaulters.sql`

11. `database/triggers/auto_grade.sql` - Create triggers
12. `database/triggers/audit_trail.sql`
13. `database/triggers/fee_due_alert.sql`

14. `database/roles/create_roles.sql` - Create roles

15. `database/seeds/sample_data.sql` - Insert sample data

## Useful Oracle Verification Queries

```sql
-- List all tables
SELECT table_name FROM user_tables ORDER BY table_name;

-- List all views
SELECT view_name FROM user_views ORDER BY view_name;

-- List all sequences
SELECT sequence_name FROM user_sequences ORDER BY sequence_name;

-- List all triggers
SELECT trigger_name FROM user_triggers ORDER BY trigger_name;

-- List all procedures
SELECT object_name FROM user_procedures WHERE object_type = 'PROCEDURE';

-- Check table structure
DESCRIBE students;

-- Check constraints
SELECT constraint_name, constraint_type, table_name 
FROM user_constraints 
WHERE table_name = 'STUDENTS';

-- Check indexes
SELECT index_name, table_name, column_name 
FROM user_ind_columns 
WHERE table_name = 'STUDENTS';
```

## Grade Scale

| Marks | Grade | Grade Points |
|-------|-------|--------------|
| 90+ | O | 10 |
| 80-89 | A+ | 9 |
| 70-79 | A | 8 |
| 60-69 | B+ | 7 |
| 50-59 | B | 6 |
| 40-49 | C | 5 |
| <40 | F | 0 |

## Database Schema Overview

```
DEPARTMENTS (1) ----< (N) STUDENTS
DEPARTMENTS (1) ----< (N) FACULTY
DEPARTMENTS (1) ----< (N) COURSES
COURSES (1) ----< (N) ENROLLMENTS
STUDENTS (1) ----< (N) ENROLLMENTS
FACULTY (1) ----< (N) ENROLLMENTS
COURSES (1) ----< (N) TIMETABLE
FACULTY (1) ----< (N) TIMETABLE
STUDENTS (1) ----< (N) ATTENDANCE
COURSES (1) ----< (N) ATTENDANCE
STUDENTS (1) ----< (N) EXAM_RESULTS
COURSES (1) ----< (N) EXAM_RESULTS
STUDENTS (1) ----< (N) FEES
STUDENTS (1) ----< (N) AI_RISK_SCORES
```
