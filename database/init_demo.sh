#!/bin/bash
set -euo pipefail

CONTAINER=${ORACLE_CONTAINER:-university_oracle}
DB_USER=${DB_USER:-uni_admin}
DB_PASS=${DB_PASS:-change_me}

wait_for_oracle() {
  for i in {1..60}; do
    if docker exec "$CONTAINER" bash -lc "echo 'SELECT 1 FROM dual;' | sqlplus -S / as sysdba >/dev/null 2>&1"; then
      return 0
    fi
    sleep 5
  done
  echo "Oracle did not become ready" >&2
  exit 1
}

wait_for_oracle

docker exec "$CONTAINER" bash -lc "sqlplus -S / as sysdba <<'EOF'
ALTER SESSION SET CONTAINER = XEPDB1;
CREATE USER ${DB_USER} IDENTIFIED BY \"${DB_PASS}\" DEFAULT TABLESPACE USERS TEMPORARY TABLESPACE TEMP QUOTA UNLIMITED ON USERS;
GRANT CONNECT, RESOURCE, CREATE VIEW, CREATE PROCEDURE, CREATE TRIGGER, CREATE SEQUENCE, CREATE TYPE TO ${DB_USER};
EXIT;
EOF"

run_dir() {
  local src="$1" dest="$2"
  docker exec "$CONTAINER" bash -lc "cd '${dest}' && for f in *.sql; do [[ -f \"\$f\" ]] && sqlplus -S ${DB_USER}/${DB_PASS}@localhost:1521/XEPDB1 @\"\$f\"; done"
}

run_dir "/opt/database/schema" "/opt/database/schema"
run_dir "/opt/database/procedures" "/opt/database/procedures"
run_dir "/opt/database/triggers" "/opt/database/triggers"
run_dir "/opt/database/views" "/opt/database/views"
run_dir "/opt/database/cursors" "/opt/database/cursors"
run_dir "/opt/database/seeds" "/opt/database/seeds"

echo "Database initialized successfully"
