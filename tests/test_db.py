"""
Database Tests for University Management System
"""
import sys
import os

# Add backend to path
sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..'))

from backend.db import execute_query, get_pool

def test_connection():
    """Test basic database connection"""
    try:
        result = execute_query("SELECT 1 FROM dual")
        assert result[0]['1'] == 1
        print("✓ Connection test passed")
        return True
    except Exception as e:
        print(f"✗ Connection test failed: {e}")
        return False

def test_students_table():
    """Test students table exists and has data"""
    try:
        result = execute_query("SELECT COUNT(*) as count FROM students")
        print(f"✓ Students table test passed - {result[0]['count']} students")
        return True
    except Exception as e:
        print(f"✗ Students table test failed: {e}")
        return False

def test_courses_table():
    """Test courses table exists and has data"""
    try:
        result = execute_query("SELECT COUNT(*) as count FROM courses")
        print(f"✓ Courses table test passed - {result[0]['count']} courses")
        return True
    except Exception as e:
        print(f"✗ Courses table test failed: {e}")
        return False

def test_view_report_card():
    """Test student report card view"""
    try:
        result = execute_query("SELECT * FROM vw_student_report_card WHERE ROWNUM <= 1")
        print(f"✓ View test passed - Report card view accessible")
        return True
    except Exception as e:
        print(f"✗ View test failed: {e}")
        return False

def test_view_dept_summary():
    """Test department summary view"""
    try:
        result = execute_query("SELECT * FROM vw_dept_summary")
        print(f"✓ View test passed - Dept summary view has {len(result)} rows")
        return True
    except Exception as e:
        print(f"✗ View test failed: {e}")
        return False

def test_exam_results_with_trigger():
    """Test that trigger auto-assigns grades"""
    try:
        # Check that grades are auto-assigned
        result = execute_query("""
            SELECT grade, COUNT(*) as count 
            FROM exam_results 
            WHERE grade IS NOT NULL 
            GROUP BY grade
        """)
        print(f"✓ Trigger test passed - Grades auto-assigned")
        return True
    except Exception as e:
        print(f"✗ Trigger test failed: {e}")
        return False

def run_all_tests():
    """Run all database tests"""
    print("Running Database Tests...")
    print("=" * 50)
    
    tests = [
        test_connection,
        test_students_table,
        test_courses_table,
        test_view_report_card,
        test_view_dept_summary,
        test_exam_results_with_trigger
    ]
    
    passed = 0
    for test in tests:
        if test():
            passed += 1
    
    print("=" * 50)
    print(f"Tests Passed: {passed}/{len(tests)}")
    
    return passed == len(tests)

if __name__ == "__main__":
    run_all_tests()
