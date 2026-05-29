/**
 * University Management System - API Client
 * Handles all HTTP requests to Flask backend
 */

const API = "/api";

// ================================
// Student API Functions
// ================================

async function getStudents() {
    try {
        const response = await fetch(`${API}/students`);
        if (!response.ok) throw new Error('Failed to fetch students');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return [];
    }
}

async function getStudent(studentId) {
    try {
        const response = await fetch(`${API}/students/${studentId}`);
        if (!response.ok) throw new Error('Failed to fetch student');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return null;
    }
}

async function getStudentReport(studentId) {
    try {
        const response = await fetch(`${API}/students/${studentId}/report`);
        if (!response.ok) throw new Error('Failed to fetch report');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return [];
    }
}

async function addStudent(data) {
    try {
        const response = await fetch(`${API}/students`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(data)
        });
        if (!response.ok) throw new Error('Failed to add student');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return { error: error.message };
    }
}

// ================================
// Course API Functions
// ================================

async function getCourses() {
    try {
        const response = await fetch(`${API}/courses`);
        if (!response.ok) throw new Error('Failed to fetch courses');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return [];
    }
}

async function getCourseStudents(courseId) {
    try {
        const response = await fetch(`${API}/courses/${courseId}/students`);
        if (!response.ok) throw new Error('Failed to fetch course students');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return [];
    }
}

// ================================
// Results API Functions
// ================================

async function getStudentResults(studentId) {
    try {
        const response = await fetch(`${API}/results/student/${studentId}`);
        if (!response.ok) throw new Error('Failed to fetch results');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return [];
    }
}

async function addResult(data) {
    try {
        const response = await fetch(`${API}/results`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(data)
        });
        if (!response.ok) throw new Error('Failed to add result');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return { error: error.message };
    }
}

async function getToppers(year = null) {
    try {
        const url = year ? `${API}/results/toppers?year=${year}` : `${API}/results/toppers`;
        const response = await fetch(url);
        if (!response.ok) throw new Error('Failed to fetch toppers');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return [];
    }
}

// ================================
// Fees API Functions
// ================================

async function getStudentFees(studentId) {
    try {
        const response = await fetch(`${API}/fees/student/${studentId}`);
        if (!response.ok) throw new Error('Failed to fetch fees');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return [];
    }
}

async function getFeeDefaulters(year = null) {
    try {
        const url = year ? `${API}/fees/defaulters?year=${year}` : `${API}/fees/defaulters`;
        const response = await fetch(url);
        if (!response.ok) throw new Error('Failed to fetch defaulters');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return [];
    }
}

async function markFeePaid(feeId) {
    try {
        const response = await fetch(`${API}/fees/${feeId}/pay`, {
            method: 'PUT'
        });
        if (!response.ok) throw new Error('Failed to mark fee as paid');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return { error: error.message };
    }
}

// ================================
// Timetable API Functions
// ================================

async function getTimetable(semester = null) {
    try {
        const url = semester ? `${API}/dashboard/timetable?semester=${semester}` : `${API}/dashboard/timetable`;
        const response = await fetch(url);
        if (!response.ok) throw new Error('Failed to fetch timetable');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return [];
    }
}

// ================================
// Dashboard API Functions
// ================================

async function getDashboardSummary() {
    try {
        const response = await fetch(`${API}/dashboard/summary`);
        if (!response.ok) throw new Error('Failed to fetch dashboard summary');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return null;
    }
}

async function getDepartments() {
    try {
        const response = await fetch(`${API}/dashboard/departments`);
        if (!response.ok) throw new Error('Failed to fetch departments');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return [];
    }
}

async function getFaculty() {
    try {
        const response = await fetch(`${API}/dashboard/faculty`);
        if (!response.ok) throw new Error('Failed to fetch faculty');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return [];
    }
}

async function getAtRiskStudents() {
    try {
        const response = await fetch(`${API}/dashboard/at-risk`);
        if (!response.ok) throw new Error('Failed to fetch at-risk students');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return [];
    }
}

// ================================
// Helper Functions
// ================================

function gradeBadge(grade) {
    if (!grade) return '<span class="badge">-</span>';
    const colors = { 'O': 'badge-o', 'A+': 'badge-aplus', 'A': 'badge-pass', 'B+': 'badge-pass', 'B': 'badge-pass', 'C': 'badge-pending', 'F': 'badge-fail' };
    return `<span class="badge ${colors[grade] || 'badge-pass'}">${grade}</span>`;
}

function statusBadge(status) {
    if (!status) return '<span class="badge">-</span>';
    
    switch (status.toLowerCase()) {
        case 'active':
            return '<span class="badge badge-active">Active</span>';
        case 'paid':
            return '<span class="badge badge-paid">Paid</span>';
        case 'overdue':
            return '<span class="badge badge-overdue">Overdue</span>';
        case 'pending':
            return '<span class="badge badge-pending">Pending</span>';
        case 'pass':
            return '<span class="badge badge-pass">Pass</span>';
        case 'fail':
            return '<span class="badge badge-fail">Fail</span>';
        default:
            return `<span class="badge">${status}</span>`;
    }
}

function formatDate(dateString) {
    if (!dateString) return '-';
    const date = new Date(dateString);
    return date.toLocaleDateString('en-IN');
}

function formatNumber(num) {
    if (num === null || num === undefined) return '-';
    return num.toLocaleString('en-IN');
}

// ================================
// Principal API Functions
// ================================

async function getPrincipalOverview() {
    try {
        const response = await fetch(`${API}/principal/overview`);
        if (!response.ok) throw new Error('Failed to fetch principal overview');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return { stats: {}, dept_stats: [], top_students: [] };
    }
}

async function getPrincipalFinancial() {
    try {
        const response = await fetch(`${API}/principal/financial-summary`);
        if (!response.ok) throw new Error('Failed to fetch financial summary');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return { fee_collection: {}, salary_outflow: {}, scholarships: {} };
    }
}

async function getFacultyRoles(roleType = null) {
    try {
        const url = roleType ? `${API}/hierarchy/faculty-roles?role_type=${roleType}` : `${API}/hierarchy/faculty-roles`;
        const response = await fetch(url);
        if (!response.ok) throw new Error('Failed to fetch faculty roles');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return [];
    }
}

async function getCollegeAdmin() {
    try {
        const response = await fetch(`${API}/hierarchy/admin`);
        if (!response.ok) throw new Error('Failed to fetch college admin');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return [];
    }
}

async function getStudentAchievements() {
    try {
        const response = await fetch(`${API}/hierarchy/achievements/students/all`);
        if (!response.ok) throw new Error('Failed to fetch student achievements');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return [];
    }
}

async function getFacultyAchievements() {
    try {
        const response = await fetch(`${API}/hierarchy/achievements/faculty/all`);
        if (!response.ok) throw new Error('Failed to fetch faculty achievements');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return [];
    }
}

async function getPlacementSummary() {
    try {
        const response = await fetch(`${API}/placements/summary`);
        if (!response.ok) throw new Error('Failed to fetch placement summary');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return [];
    }
}

async function getPlacements() {
    try {
        const response = await fetch(`${API}/placements/`);
        if (!response.ok) throw new Error('Failed to fetch placements');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return [];
    }
}

async function getAiRiskPredictAll() {
    try {
        const response = await fetch(`${API}/ai/predict/all`);
        if (!response.ok) throw new Error('AI service unavailable');
        return await response.json();
    } catch (error) {
        console.error('Error:', error);
        return [];
    }
}
