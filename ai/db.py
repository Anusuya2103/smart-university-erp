import os
import oracledb

_pool = None


def execute_query(sql, params=None):
    global _pool
    if _pool is None:
        _pool = oracledb.create_pool(
            user=os.getenv("ORACLE_USER", "uni_admin"),
            password=os.getenv("ORACLE_PASS", "change_me"),
            dsn=os.getenv("ORACLE_DSN", "localhost:1521/XEPDB1"),
            min=1,
            max=5,
        )

    with _pool.acquire() as connection:
        with connection.cursor() as cursor:
            cursor.execute(sql, params or {})
            if cursor.description is None:
                return []
            columns = [column[0].lower() for column in cursor.description]
            return [dict(zip(columns, row)) for row in cursor.fetchall()]
