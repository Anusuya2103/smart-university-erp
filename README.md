# AI-Integrated Smart University Management System

A production-grade University ERP built with **Oracle 21c XE**, **Java Spring Boot + JDBC**, **Python AI Microservice**, and **HTML/CSS/JS** frontend.

## Tech Stack

| Layer | Technology |
|---|---|
| Database | Oracle 21c XE (Docker) — 46 tables, 500+ records |
| Backend | Java 17 + Spring Boot 3.2 + JDBC (JdbcTemplate) |
| AI Service | Python Flask + scikit-learn + NLP chatbot |
| Frontend | Plain HTML5, CSS3, Vanilla JavaScript |

## Project Structure

```
university_mgmt_system/
├── java-backend/               # Spring Boot + JDBC backend
│   ├── pom.xml
│   └── src/main/java/com/university/
│       ├── UniversityApplication.java
│       ├── config/CorsConfig.java
│       ├── util/JdbcUtil.java
│       └── controller/
│           ├── StudentController.java
│           ├── CourseController.java
│           ├── ResultController.java
│           ├── FeeController.java
│           ├── DashboardController.java
│           ├── AuthController.java
│           ├── AcademicsController.java
│           ├── HierarchyController.java
│           ├── PlacementController.java
│           ├── GrievanceController.java
│           ├── LibraryController.java
│           ├── HostelController.java
│           ├── EventController.java
│           ├── CounsellingController.java
│           ├── TransferController.java
│           ├── TransportController.java
│           ├── MedicalController.java
│           ├── PrincipalController.java
│           └── AiController.java
│
├── ai/                         # Python AI Microservice (port 5001)
│   ├── ai_service.py           # Flask app — risk prediction + chatbot
│   ├── risk_predictor.py       # RandomForest ML model
│   └── chatbot.py              # NLP chatbot with live DB queries
│
├── database/
│   ├── schema/                 # 01-09 SQL schema files
│   └── seeds/                  # Sample data SQL files
│
├── frontend/
│   ├── index.html              # Login page
│   ├── css/style.css
│   ├── js/api.js
│   └── pages/
│       ├── student_dashboard.html
│       ├── faculty_dashboard.html
│       ├── admin_panel.html
│       └── principal_dashboard.html
│
└── .env                        # DB credentials
```

## Setup Instructions

### Step 1: Start Oracle Database
```bash
docker start university_oracle
# Or create fresh:
docker run -d --name university_oracle \
  -p 1521:1521 -e ORACLE_PWD=oracle123 -e ORACLE_PDB=ORCLPDB1 \
  container-registry.oracle.com/database/express:21.3.0-xe
```

### Step 2: Start Java Backend (Spring Boot + JDBC)
```bash
cd java-backend
mvn spring-boot:run
# Runs on http://localhost:5000
```

### Step 3: Start Python AI Microservice
```bash
py ai/ai_service.py
# Runs on http://localhost:5001
```

### Step 4: Open Frontend
Open `frontend/index.html` in your browser.

## Login Credentials

| Role | Username | Password |
|---|---|---|
| Student | CS001 | 15052003 |
| Student | CS002 | 20082003 |
| Faculty/HOD | EMP201 | EMP201@2025 |
| Admin | admin | admin@2025 |
| Principal | principal | principal@2025 |

## API Endpoints (89 total)

All endpoints on `http://localhost:5000/api/`

| Module | Endpoints |
|---|---|
| Auth | POST /auth/login |
| Students | GET/POST /students/, GET/PUT /students/{id} |
| Courses | GET/POST /courses/, GET /courses/{id}/students |
| Results | GET /results/student/{id}, POST /results/, GET /results/toppers |
| Fees | GET /fees/student/{id}, GET /fees/defaulters, PUT /fees/{id}/pay |
| Dashboard | GET /dashboard/summary, /at-risk, /timetable, /db-info |
| Academics | GET /academics/cgpa/{id}, /full-transcript/{id}, /clubs, /graduation-status/{id} |
| Hierarchy | GET /hierarchy/admin, /faculty-roles, /tutor/{id}/students, /achievements/* |
| Counselling | GET /counselling/seat-matrix, /rounds, /applications, /student/{id}/admission |
| Placements | GET /placements/, /placements/summary |
| Grievances | GET/POST /grievances/, PUT /grievances/{id}/resolve |
| Library | GET /library/student/{id}, /library/overdue |
| Hostel | GET /hostel/, /hostel/student/{id} |
| Events | GET /events/, POST /events/{id}/register |
| Transport | GET /transport/routes, /transport/student/{id} |
| Medical | GET /medical/student/{id} |
| Principal | GET /principal/overview, /principal/financial-summary |
| AI | GET /ai/predict/{id}, /ai/predict/all, POST /ai/chat |

## Database — 46 Tables

Core: students, faculty, departments, courses, enrollments, exam_results, internal_marks, fees, attendance, timetable

Academic: graduation_requirements, arrears, clubs, club_memberships, academic_counselling

Admission: admission_applications, counselling_rounds, seat_matrix, seat_allotments, document_verification

Hierarchy: college_admin, faculty_roles, tutor_assignments, faculty_workload

Achievements: student_achievements, faculty_achievements, dept_achievements, gate_registrations

Services: hostel_allotments, library_transactions, placements, grievances, events, event_registrations, scholarships, notifications, bus_routes, bus_allocations, faculty_salary, medical_records, exam_schedule, faculty_leave, student_transfers, user_credentials, ai_risk_scores, audit_log
# smart-university-erp
