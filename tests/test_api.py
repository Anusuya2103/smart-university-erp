"""
API Tests for University Management System
"""
import pytest
import requests
import sys
import os

# Base URL for API
BASE_URL = "http://localhost:5000"

def test_root():
    """Test root endpoint"""
    try:
        response = requests.get(f"{BASE_URL}/")
        assert response.status_code == 200
        data = response.json()
        assert "message" in data
        assert data["status"] == "running"
        print("✓ Root test passed")
        return True
    except Exception as e:
        print(f"✗ Root test failed: {e}")
        return False

def test_health_check():
    """Test health check endpoint"""
    try:
        response = requests.get(f"{BASE_URL}/api/health")
        assert response.status_code == 200
        print("✓ Health check passed")
        return True
    except Exception as e:
        print(f"✗ Health check failed: {e}")
        return False

def test_get_students():
    """Test GET students endpoint"""
    try:
        response = requests.get(f"{BASE_URL}/api/students")
        assert response.status_code == 200
        students = response.json()
        assert isinstance(students, list)
        print(f"✓ Get students test passed - {len(students)} students")
        return True
    except Exception as e:
        print(f"✗ Get students test failed: {e}")
        return False

def test_get_courses():
    """Test GET courses endpoint"""
    try:
        response = requests.get(f"{BASE_URL}/api/courses")
        assert response.status_code == 200
        courses = response.json()
        assert isinstance(courses, list)
        print(f"✓ Get courses test passed - {len(courses)} courses")
        return True
    except Exception as e:
        print(f"✗ Get courses test failed: {e}")
        return False

def test_get_dashboard():
    """Test dashboard summary endpoint"""
    try:
        response = requests.get(f"{BASE_URL}/api/dashboard/summary")
        assert response.status_code == 200
        data = response.json()
        assert "total_students" in data
        assert "total_faculty" in data
        assert "department_summary" in data
        print("✓ Dashboard test passed")
        return True
    except Exception as e:
        print(f"✗ Dashboard test failed: {e}")
        return False

def test_get_defaulters():
    """Test fee defaulters endpoint"""
    try:
        response = requests.get(f"{BASE_URL}/api/fees/defaulters")
        assert response.status_code == 200
        defaulters = response.json()
        assert isinstance(defaulters, list)
        print(f"✓ Defaulters test passed - {len(defaulters)} defaulters")
        return True
    except Exception as e:
        print(f"✗ Defaulters test failed: {e}")
        return False

def test_get_toppers():
    """Test toppers endpoint"""
    try:
        response = requests.get(f"{BASE_URL}/api/results/toppers")
        assert response.status_code == 200
        toppers = response.json()
        assert isinstance(toppers, list)
        print(f"✓ Toppers test passed - {len(toppers)} toppers")
        return True
    except Exception as e:
        print(f"✗ Toppers test failed: {e}")
        return False

def test_post_student():
    """Test POST student endpoint"""
    try:
        new_student = {
            "roll_no": "TEST001",
            "first_name": "Test",
            "last_name": "Student",
            "dob": "2003-01-01",
            "gender": "Male",
            "email": "test@student.edu",
            "phone": "1234567890",
            "dept_id": 1,
            "semester": 1,
            "year_of_join": 2025,
            "status": "active"
        }
        response = requests.post(f"{BASE_URL}/api/students", json=new_student)
        assert response.status_code == 201
        print("✓ Post student test passed")
        return True
    except Exception as e:
        print(f"✗ Post student test failed: {e}")
        return False

def test_post_result():
    """Test POST result endpoint"""
    try:
        new_result = {
            "student_id": 1001,
            "course_id": 301,
            "exam_type": "mid-term",
            "marks_obtained": 75,
            "max_marks": 100,
            "semester": 4,
            "academic_year": "2025-26",
            "exam_date": "2025-01-15"
        }
        response = requests.post(f"{BASE_URL}/api/results", json=new_result)
        assert response.status_code == 201
        print("✓ Post result test passed")
        return True
    except Exception as e:
        print(f"✗ Post result test failed: {e}")
        return False

def run_all_tests():
    """Run all API tests"""
    print("Running API Tests...")
    print("=" * 50)
    
    tests = [
        test_root,
        test_health_check,
        test_get_students,
        test_get_courses,
        test_get_dashboard,
        test_get_defaulters,
        test_get_toppers,
    ]
    
    passed = 0
    for test in tests:
        if test():
            passed += 1
    
    print("=" * 50)
    print(f"Tests Passed: {passed}/{len(tests)}")
    print("\nNote: Run backend server before executing API tests")
    
    return passed == len(tests)

if __name__ == "__main__":
    run_all_tests()
