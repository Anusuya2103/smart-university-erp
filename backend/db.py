"""
Database module for University Management System
Handles Oracle database connections using python-oracledb
"""
import oracledb
from typing import List, Dict, Any, Optional
from backend.config import ORACLE_USER, ORACLE_PASS, ORACLE_DSN, DB_MIN_CONNECTIONS, DB_MAX_CONNECTIONS

# Global connection pool
_connection_pool = None

def get_pool():
    """Get or create the database connection pool"""
    global _connection_pool
    if _connection_pool is None:
        _connection_pool = oracledb.create_pool(
            user=ORACLE_USER,
            password=ORACLE_PASS,
            dsn=ORACLE_DSN,
            min=DB_MIN_CONNECTIONS,
            max=DB_MAX_CONNECTIONS
        )
    return _connection_pool

def get_connection():
    """Get a connection from the pool"""
    pool = get_pool()
    return pool.acquire()

def close_pool():
    """Close the connection pool"""
    global _connection_pool
    if _connection_pool:
        _connection_pool.close()
        _connection_pool = None

def execute_query(sql: str, params: Optional[Dict[str, Any]] = None) -> List[Dict[str, Any]]:
    """
    Execute a SELECT query and return results as list of dictionaries
    Column names are lowercased for consistency
    """
    connection = None
    cursor = None
    try:
        connection = get_connection()
        cursor = connection.cursor()
        
        if params:
            cursor.execute(sql, params)
        else:
            cursor.execute(sql)
        
        # Get column names from cursor description
        columns = [col[0].lower() for col in cursor.description]
        
        # Fetch all results
        results = []
        for row in cursor.fetchall():
            results.append(dict(zip(columns, row)))
        
        return results
        
    except oracledb.Error as e:
        print(f"Database error: {e}")
        raise
    finally:
        if cursor:
            cursor.close()
        if connection:
            pool = get_pool()
            pool.release(connection)

def execute_dml(sql: str, params: Optional[Dict[str, Any]] = None) -> int:
    """
    Execute INSERT, UPDATE, or DELETE statement
    Returns the number of affected rows
    """
    connection = None
    cursor = None
    try:
        connection = get_connection()
        cursor = connection.cursor()
        
        if params:
            cursor.execute(sql, params)
        else:
            cursor.execute(sql)
        
        connection.commit()
        return cursor.rowcount
        
    except oracledb.Error as e:
        if connection:
            connection.rollback()
        print(f"Database error: {e}")
        raise
    finally:
        if cursor:
            cursor.close()
        if connection:
            pool = get_pool()
            pool.release(connection)

def call_procedure(proc_name: str, params: Optional[Dict[str, Any]] = None):
    """
    Call a stored procedure
    Note: Oracle stored procedures with OUT parameters need special handling
    """
    connection = None
    cursor = None
    try:
        connection = get_connection()
        cursor = connection.cursor()
        
        if params:
            # Convert params dict to tuple format expected by callproc
            param_values = list(params.values())
            cursor.callproc(proc_name, param_values)
        else:
            cursor.callproc(proc_name)
        
        connection.commit()
        
    except oracledb.Error as e:
        if connection:
            connection.rollback()
        print(f"Database error: {e}")
        raise
    finally:
        if cursor:
            cursor.close()
        if connection:
            pool = get_pool()
            pool.release(connection)

def get_next_id(sequence_name: str) -> int:
    """Get next value from an Oracle sequence"""
    sql = f"SELECT {sequence_name}.NEXTVAL FROM dual"
    result = execute_query(sql)
    return result[0]['nextval']
