# Demo Walkthrough

## 1. Login and Role Separation
- Open the login page.
- Show an invalid-login response.
- Log in as student, faculty/HOD, admin, and principal.
- Demonstrate that role-specific navigation appears for each account.

## 2. Student Journey
- View academic summary, results, fees, attendance, timetable, library, hostel, transport, medical, grievances, clubs, achievements, and admission status.
- Ask the AI assistant about results, fees, attendance, timetable, and profile.
- Create a grievance and show its lifecycle.

## 3. Faculty Journey
- Review assigned classes and student academic information.
- Use student-risk data to identify intervention candidates.

## 4. Admin Operations
- Review 46-table database overview and live counts.
- Manage students and courses.
- Review placements, hostel, library, counselling, leave, and timetable operations.

## 5. Principal Analytics
- Show university, department, finance, placement, achievement, and AI-insight dashboards.
- Highlight at-risk students, risk factors, and recommendations.

## 6. Technical Uniqueness
- Explain Oracle sequences, triggers, views, procedures, cursors, and audit trails.
- Explain the Spring Boot/JDBC backend and role-protected API.
- Explain the Python AI/risk microservice and rule-based chatbot fallback.
- Explain Dockerized deployment and CI automation.

## Demo Recording Status

A narrated video was not recorded in this environment because no Oracle-backed application session was available and the display recorder could not capture a full narrated workflow. The real login UI and database-outage behavior are documented with screenshots in `demo/screenshots/`.

## Final Demo Recording Status

No narrated `demo.mp4` was created in this environment. A full scene-by-scene script is maintained here, and genuine login/dashboard browser captures were reviewed. Recording remains unavailable rather than simulated.

## Verified Recording Update — 2026-12-25

The live application is now database-backed. Verified scenes include the login page, `CS001` authentication, `/api/auth/me` identity resolution, and the student dashboard profile loaded from Oracle. Optional widgets with 403 or no seeded data must be shown as limitations rather than successful features.
