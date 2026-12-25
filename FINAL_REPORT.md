# Final Engineering Report

## 1. Original Project Assessment

The original repository had meaningful domain breadth and a large Oracle data model, but it presented two separate backends and duplicate frontend copies, contained hardcoded credentials/endpoints, exposed demo passwords, lacked complete session verification, and could not honestly claim database/AI workflows without runtime verification.

## 2. Major Architectural Improvements

- Consolidated runtime to Spring Boot plus an isolated Python AI microservice.
- Added server-side `/api/auth/me` session identity verification.
- Added centralized frontend logout and dashboard guard behavior.
- Made AI service URLs environment-configurable.
- Made database health reflect a real Oracle query.
- Converted database outages in authentication into HTTP 503 responses.
- Added a Docker demo configuration and GitHub Actions CI.
- Added generated-artifact cleanup and stronger `.gitignore` rules.

## 3. Files Removed

The legacy Flask backend and duplicate frontend were removed during the prior repository cleanup because Spring Boot was already the deployed backend and the static frontend was the consolidated UI.

Generated local caches and build artifacts were removed during this transformation.

## 4. Files Added

- `PROJECT_AUDIT.md`
- `TEST_REPORT.md`
- `FINAL_REPORT.md`
- `.env.example`
- `.github/workflows/ci.yml`
- `Dockerfile`
- `docker-compose.demo.yml`
- `ai/Dockerfile`
- `ai/db.py`
- `database/init_demo.sh`
- `database/seeds/demo_credentials.sql`
- `docs/demo_script.md`
- `java-backend/src/main/java/com/university/config/SecurityConfig.java`
- `java-backend/src/main/resources/static/js/auth.js`
- Python and Java unit tests
- `demo/screenshots/login.png`
- `demo/screenshots/login-error.png`

## 5. Important Files Modified

- `java-backend/src/main/java/com/university/controller/AuthController.java`
- `java-backend/src/main/java/com/university/controller/AiController.java`
- `java-backend/src/main/java/com/university/UniversityApplication.java`
- `java-backend/src/main/resources/application.properties`
- `java-backend/src/main/resources/static/index.html`
- Student, faculty, admin, and principal dashboard HTML
- `ai/risk_predictor.py`
- `ai/ai_service.py`
- `requirements.txt`
- `.gitignore`
- `README.md`

## 6. Frontend Improvements

- Added session identity and logout handling.
- Added route role checking against `/api/auth/me`.
- Replaced the faculty dashboard's hardcoded faculty ID with authenticated `ref_id`.
- Normalized legacy `localhost:5000` fetch URLs to same-origin API paths.
- Captured genuine login and database-outage screenshots.

## 7. Backend Improvements

- Added session identity and logout endpoints.
- Retained BCrypt/password migration compatibility for existing demo databases.
- Added configured AI service URL support.
- Added 503 error handling for database outages during login.
- Changed health endpoint to execute Oracle connectivity validation.
- Restricted CORS to known local origins and credentialed sessions.

## 8. Database Improvements

- Preserved Oracle schema and seed structure.
- Added a demo initialization script.
- Added an environment template for database credentials.
- Documented migration tooling and Oracle Testcontainers as future work.
- Did not claim database workflows as verified without an active listener.

## 9. AI/ML Improvements

- Added numeric and range validation for risk features.
- Added Flask JSON request validation.
- Added tests for intents, malformed chatbot payloads, risk profiles, and invalid attendance.
- Clearly documented that the current model uses synthetic data and is not a validated real-world predictor.

## 10. Security Improvements

- Added Spring Security session authorization.
- Added BCrypt-compatible password handling.
- Added server-side session identity verification.
- Restricted CORS origins.
- Removed duplicate backend route exposure.
- Documented that real credentials should be rotated if ever committed.

No real API key or token pattern was found in tracked source.

## 11. Testing Results

- Java/Maven: 1 test passed.
- Python/pytest: 7 tests passed.
- Spring root endpoint: HTTP 200.
- Spring health endpoint: HTTP 503 and `database: unavailable` without Oracle.
- Live invalid login: HTTP 503 after the corrected error handling.
- Python AI service: started successfully on port 5001.
- Live chatbot: executed; returned explicit Oracle connection failure because no listener was available.

## 12. Application Execution Results

Spring Boot and the Python AI microservice started locally. The browser-loaded login page and health/auth error behavior were executed. Oracle-backed CRUD, role dashboards, and database seed workflows were not executed because no Oracle listener/container was available.

## 13. Features Successfully Verified

- Static login UI load.
- Spring application startup.
- Spring root HTTP response.
- Real database health degradation.
- Login database-outage handling.
- Python AI service startup.
- Chat request parsing and explicit database error.
- Risk feature validation.
- Automated unit and API tests.

## 14. Demo Status

No narrated video was recorded. Two real screenshots are stored in `demo/screenshots/`:

- `demo/screenshots/login.png`
- `demo/screenshots/login-error.png`

A complete scene-by-scene demonstration script is available in `docs/demo_script.md`.

## 15. Remaining Limitations

- Oracle is required for authentication and ERP workflow verification.
- Dashboard workflows require live seed data.
- Cross-entity student/faculty ownership authorization needs service-level tests.
- Static dashboards are maintainable but large and repetitive.
- ML model is synthetic and not production validated.
- No genuine video narration or end-to-end role workflow was recorded.
- Database migration tooling should replace repeated ad hoc SQL scripts.

## 16. Recommended Future Work

- Run Oracle 21c XE and execute seed/workflow integration tests.
- Add PostgreSQL or Oracle Testcontainers tests to CI.
- Add Flyway/Liquibase migrations.
- Add JWT or a hardened session strategy for distributed deployment.
- Add student/faculty/admin/principal MockMvc integration tests.
- Add a React or modular frontend migration.
- Replace synthetic ML training with governed historical data and genuine metrics.
- Record a narrated demo after database workflows are active.

## Transformation Update — 2026-12-25

- A live Oracle 21c XE listener and 45-table `UNI_ADMIN` schema were available for verification.
- `/api/health` returned HTTP 200 with database-connected status.
- Demo login `CS001 / 15052003` was executed successfully.
- Authentication now resolves the stale credential `ref_id=1001` to the actual student record `student_id=1016`.
- `/api/auth/me` returned the resolved profile (`Amit Kumar`, `CS001`, department 1, semester 4).
- The real student dashboard opened in-browser and rendered profile and overview data.
- Some optional API widgets returned 403 or empty seeded values; these were not overstated as fully verified workflows.

## Final Directory Structure

```text
smart-university-erp/
├── ai/
├── database/
├── demo/screenshots/
├── docs/
├── java-backend/
├── tests/
├── .github/workflows/
├── Dockerfile
├── docker-compose.demo.yml
├── PROJECT_AUDIT.md
├── TEST_REPORT.md
├── FINAL_REPORT.md
└── README.md
```

## Commands

### Run Spring Boot

```bash
mvn -f java-backend/pom.xml spring-boot:run
```

### Run AI service

```bash
python ai/ai_service.py
```

### Run tests

```bash
mvn -f java-backend/pom.xml test
pytest -q tests
```

### Run Docker demo

```bash
cp .env.example .env
docker compose -f docker-compose.demo.yml up --build
```

## Resume Achievements

- Built a role-based full-stack university ERP using Java, Spring Boot, Oracle, Python, and REST APIs.
- Added session authentication, role controls, database health checks, and secure password migration behavior.
- Implemented an explainable Random Forest risk service and rule-based university chatbot baseline.
- Improved Oracle database setup, Docker demo automation, CI, testing, screenshots, and technical documentation.
