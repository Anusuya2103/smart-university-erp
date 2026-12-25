# Project Audit

## Audit Date
2026-12-25

## Scope
A source-level and runtime-oriented audit of the Java Spring Boot application, Python AI service, Oracle database scripts, static frontend, tests, CI, Docker configuration, and repository metadata.

## Current Architecture

```mermaid
flowchart LR
    User --> StaticUI[Static HTML/CSS/JavaScript]
    StaticUI --> Spring[Spring Boot REST API]
    Spring --> Oracle[(Oracle 21c XE)]
    Spring --> AI[Python Flask AI Microservice]
    AI --> Oracle
```

- Java 17 with Spring Boot 3.2 and Spring JDBC.
- Server-served static HTML/CSS/JavaScript dashboards.
- Python Flask risk/chat microservice.
- Oracle 21c XE schemas, sequences, triggers, views, procedures, and cursors.
- Docker Compose and GitHub Actions provide demo and CI setup.

## Technology Stack

| Area | Technology | Purpose |
|---|---|---|
| Backend | Java 17, Spring Boot 3.2, Spring JDBC | REST API and static UI delivery |
| Security | Spring Security, BCrypt | Session authentication and password hashing |
| Database | Oracle 21c XE | Enterprise relational data platform |
| AI | Python, Flask, scikit-learn, NumPy, joblib | Risk and chatbot microservice |
| Frontend | HTML5, CSS3, Vanilla JavaScript | Existing role-specific dashboards |
| Testing | JUnit, pytest | Backend/AI unit tests |
| CI | GitHub Actions | Java and Python checks |
| Deployment | Docker, Docker Compose | Demo environment |

## Feature Inventory

Verified by source inspection:

- Student, faculty/HOD, admin, and principal dashboards.
- Student results, fees, attendance, timetable, library, hostel, transport, medical, clubs, achievements, and grievances.
- Admission counselling, seat allotment, and document verification data models.
- Placements, hostel, library, events, hierarchy, financial, and principal analytics controllers.
- Random Forest-based risk score and rule-based chatbot API.
- Oracle schema for approximately 46 application tables.
- Session login/logout and role-aware route authorization.

Not yet runtime-verified: database-backed workflows requiring an operational Oracle instance.

## Identified Problems and Severity

| Area | Finding | Severity | Status |
|---|---|---:|---|
| Security | Frontend still used sessionStorage identity and role as the source of navigation assumptions | High | Improved with `/api/auth/me` and auth guard |
| Security | Several pages used hardcoded student/faculty IDs or localhost endpoints | High | Improved through `/api/auth/me`, normalized fetch URLs, and faculty identity |
| Security | `/api/health` claimed database connectivity without a database query | Medium | Improved with an actual Oracle query and 503 response |
| Security | Legacy plaintext password migration path remains | Medium | Retained only for existing demo databases; new demo passwords use BCrypt |
| Architecture | AI URL was hardcoded in the Spring controller | Medium | Improved using `ai.service.url` configuration |
| Frontend | Static pages are large, duplicate navigation patterns, and have broad `innerHTML` rendering | Medium | Partially improved; React migration remains a future change |
| Frontend | Loading, empty, and error states are inconsistent | Medium | Not fully standardized |
| Backend | Database table-info endpoint exposes internal table names/counts | Medium | Requires role restriction and should be removed from public dashboard exposure |
| Testing | Existing suite is too small for 24 Java controllers and 46-table workflows | High | New unit tests added; integration tests remain required |
| AI/ML | Training data is synthetic and model quality is not historically validated | High | Clearly documented; genuine evaluation remains unavailable without historical data |
| AI/ML | Chatbot is regex/rule-based rather than a trained intent model | Medium | Documented as a baseline implementation |
| Database | Docker initialization scripts are not a complete migration framework | High | Demo initialization script added; migration tooling remains recommended |
| Database | Oracle service setup and seed execution need full runtime verification | High | Not verified without a running Oracle container |
| Repository | Generated caches and build artifacts had been present locally | Low | Removed and ignored |
| Documentation | README previously overstated some readiness and did not clearly separate verified work | High | Rewritten and future audit files added |

## Implementation Plan

1. Remove generated artifacts and strengthen `.gitignore`.
2. Add session identity verification and route guards.
3. Replace hardcoded AI and faculty identity assumptions.
4. Make health checks reflect real database connectivity.
5. Validate AI model inputs and chatbot request bodies.
6. Add unit and focused integration tests.
7. Start the Spring application and record actual startup/API results.
8. Run browser automation where practical.
9. Produce screenshots and demo artifacts only from the real application.
10. Commit only verified changes.

## Completed During This Transformation

- Added `/api/auth/me` for server-side session identity.
- Added centralized frontend authentication guard/logout helper.
- Added a faculty ID fallback based on authenticated `ref_id`.
- Added configurable AI microservice URL support.
- Reworked `/api/health` to execute a real Oracle query.
- Added chatbot request validation and risk feature validation.
- Added Python tests for intent detection and risk prediction input behavior.
- Added demo CI and Docker configuration.
- Removed legacy Flask backend and duplicate frontend source in the prior cleanup.

## Remaining Limitations

- Oracle-backed workflows require Oracle 21c XE or a compatible test database.
- Cross-role endpoint authorization should be strengthened with service-level ownership checks.
- No historical university outcome dataset exists, so model accuracy cannot be honestly reported.
- Static dashboards should be migrated or modularized to improve maintainability.
- A complete live demo cannot be claimed until the database and browser workflows are executed.

## Post-Audit Verification Update — 2026-12-25

- Critical identity mismatch found and fixed: stale `user_credentials.ref_id=1001` for `CS001` could not address actual student row `1016`.
- Login and `/api/auth/me` now resolve students by roll number and actual student ID; the same pattern is used for faculty employee IDs.
- Live Oracle 21c XE verification found 45 tables in `UNI_ADMIN`; `/api/health` returned HTTP 200 and database-connected status.
- Browser login verified `Amit Kumar` / `CS001` and the student dashboard rendered real profile data.
- Remaining 403 responses on optional widgets require endpoint-level ownership/seeding review and are not reported as successful features.
