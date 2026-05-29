#!/bin/bash
# Initialization script - run after Oracle container is ready
# Usage: docker exec university_oracle bash /opt/schema/init.sh

# Create user in XEPDB1 (as sysdba)
echo "Creating uni_admin user..."
docker exec university_oracle bash -c "sqlplus -S / as sysdba <<'EOF'
ALTER SESSION SET CONTAINER = XEPDB1;
CREATE USER uni_admin IDENTIFIED BY \"uni_admin123\"
DEFAULT TABLESPACE USERS
TEMPORARY TABLESPACE TEMP
QUOTA UNLIMITED ON USERS;
GRANT CONNECT, RESOURCE TO uni_admin;
GRANT CREATE VIEW TO uni_admin;
GRANT CREATE PROCEDURE TO uni_admin;
GRANT CREATE TRIGGER TO uni_admin;
GRANT CREATE SEQUENCE TO uni_admin;
GRANT CREATE TYPE TO uni_admin;
EXIT;
EOF"

echo "Running schema scripts..."
docker exec university_oracle bash -c "cd /opt/schema && sqlplus uni_admin/uni_admin123@localhost:1521/XEPDB1 @02_create_tables.sql"
docker exec university_oracle bash -c "cd /opt/schema && sqlplus uni_admin/uni_admin123@localhost:1521/XEPDB1 @03_sequences.sql"
docker exec university_oracle bash -c "cd /opt/schema && sqlplus uni_admin/uni_admin123@localhost:1521/XEPDB1 @04_indexes.sql"

echo "Running procedures..."
docker exec university_oracle bash -c "cd /opt/procedures && sqlplus uni_admin/uni_admin123@localhost:1521/XEPDB1 @fee_defaulters.sql"
docker exec university_oracle bash -c "cd /opt/procedures && sqlplus uni_admin/uni_admin123@localhost:1521/XEPDB1 @generate_marksheet.sql"
docker exec university_oracle bash -c "cd /opt/procedures && sqlplus uni_admin/uni_admin123@localhost:1521/XEPDB1 @calculate_cgpa.sql"

echo "Running triggers..."
docker exec university_oracle bash -c "cd /opt/triggers && sqlplus uni_admin/uni_admin123@localhost:1521/XEPDB1 @fee_due_alert.sql"
docker exec university_oracle bash -c "cd /opt/triggers && sqlplus uni_admin/uni_admin123@localhost:1521/XEPDB1 @audit_trail.sql"
docker exec university_oracle bash -c "cd /opt/triggers && sqlplus uni_admin/uni_admin123@localhost:1521/XEPDB1 @auto_grade.sql"

echo "Running views..."
docker exec university_oracle bash -c "cd /opt/views && sqlplus uni_admin/uni_admin123@localhost:1521/XEPDB1 @dept_summary.sql"
docker exec university_oracle bash -c "cd /opt/views && sqlplus uni_admin/uni_admin123@localhost:1521/XEPDB1 @topper_list.sql"
docker exec university_oracle bash -c "cd /opt/views && sqlplus uni_admin/uni_admin123@localhost:1521/XEPDB1 @student_report_card.sql"

echo "Running cursors..."
docker exec university_oracle bash -c "cd /opt/cursors && sqlplus uni_admin/uni_admin123@localhost:1521/XEPDB1 @at_risk_students.sql"
docker exec university_oracle bash -c "cd /opt/cursors && sqlplus uni_admin/uni_admin123@localhost:1521/XEPDB1 @dept_results.sql"

echo "Running seed data..."
docker exec university_oracle bash -c "cd /opt/seeds && sqlplus uni_admin/uni_admin123@localhost:1521/XEPDB1 @sample_data.sql"

echo "Database initialization complete!"
echo "Connection details: localhost:1521/XEPDB1 | user: uni_admin | pass: uni_admin123"