# Smart University ERP

[![CI](https://github.com/Anusuya2103/smart-university-erp/actions/workflows/ci.yml/badge.svg)](https://github.com/Anusuya2103/smart-university-erp/actions)

A full-stack university operations platform covering academic records, admissions, placements, finance, student services, administration, and AI-assisted academic-risk analysis.

## Project Highlights

- Five role-based experiences: student, faculty/HOD, admin, and principal.
- Oracle 21c XE schema with sequences, views, triggers, procedures, cursors, constraints, and audit records.
- Java 17/Spring Boot REST API with JDBC, BCrypt-compatible authentication, server-side sessions, and role-aware authorization.
- Python AI microservice providing an explainable Random Forest student-risk score and rule-based university chatbot.
- 46-table data model and seed/demo workflows for realistic end-to-end demonstrations.
- Docker Compose demo environment and GitHub Actions CI.

## Architecture

```mermaid
flowchart LR
    Browser -->|HTTP / session cookie| Spring[Spring Boot API + Static UI]
    Spring -->|JDBC| Oracle[(Oracle 21c XE)]
    Spring -->|REST| AI[Python AI Microservice]
    AI -->|Oracle DB access| Oracle
```

## Implemented Use Cases

| Role | Key workflows |
|---|---|
| Student | Results, attendance, fees, timetable, library, hostel, transport, medical, clubs, achievements, grievance, admission documents, transcript |
| Faculty/HOD | Academic dashboard, student-risk visibility, faculty and department workflows |
| Admin | Student/course operations, counselling, placements, hostel, library, grievance resolution, timetable and database overview |
| Principal | University KPIs, department performance, finance, placements, achievements, AI insights |

## Unique Features

- **TNEA admission and counselling module:** application ranking, quota/seat matrix, allotment, and document verification.
- **Academic-risk insights:** attendance, marks, arrears, fees, and semester features generate risk factors and recommendations.
- **Database-first ERP design:** real Oracle views/procedures/triggers support reporting and audit behavior rather than an API-only prototype.
- **Role-separated dashboards:** each persona receives a focused workflow and server-access controls.
- **Cross-functional university records:** admissions connect to academics, finance, hostel, transport, health, placements, and student support.

## Demo

See [`docs/demo_script.md`](docs/demo_script.md) for the complete walkthrough.

Development demo accounts:

| Role | Username | Password |
|---|---|---|
| Student | `CS001` | `15052003` |
| Faculty/HOD | `EMP201` | `EMP201@2025` |
| Admin | `admin` | `admin@2025` |
| Principal | `principal` | `principal@2025` |

Demo credentials are for local demonstration only. Replace or disable them in every non-development environment.

### Complete Product Demo

[![Smart University ERP product demo](demo/thumbnail.png)](demo/product_demo.mp4)

- [`demo/product_demo.mp4`](demo/product_demo.mp4) — complete 1920×1080, 30 FPS narrated browser walkthrough.
- [`demo/narration_script.md`](demo/narration_script.md) — timestamped narration.
- [`demo/storyboard.md`](demo/storyboard.md) — scene-by-scene storyboard.
- [`demo/feature_inventory.md`](demo/feature_inventory.md) — verified and limited feature status.
- [`demo/DEMO_REPORT.md`](demo/DEMO_REPORT.md) — final quality and verification report.

## Run Locally

### Docker Demo

```bash
cp .env.example .env
docker compose -f docker-compose.demo.yml up --build
```

Open:

- Application: http://localhost:5000
- AI service: http://localhost:5001
- Oracle: localhost:1521/XEPDB1

Initialize the database after Oracle is healthy:

```bash
ORACLE_CONTAINER=university_oracle DB_USER=uni_admin DB_PASS=change_me bash database/init_demo.sh
```

### Manual Run

1. Start Oracle 21c XE.
2. Initialize schema and seed data.
3. Start Spring Boot:

```bash
cd java-backend
mvn spring-boot:run
```

4. Start the AI service:

```bash
python ai/ai_service.py
```

The application is available at http://localhost:5000.

## Configuration

Copy `.env.example` and provide real values. Do not commit secrets.

| Variable | Purpose |
|---|---|
| `DB_URL` | Oracle JDBC URL |
| `DB_USER` | Oracle application user |
| `DB_PASS` | Oracle application password |
| `AI_SERVICE_URL` | Spring-to-AI service URL |
| `ORACLE_PWD` | Oracle container system password |

## Testing

```bash
mvn -f java-backend/pom.xml test
pytest -q tests
```

GitHub Actions executes both Java and Python checks on pushes and pull requests.

## Repository Structure

```text
java-backend/       Spring Boot API and served static UI
ai/                 Risk prediction and rule-based chatbot microservice
database/           Oracle schema, seeds, procedures, triggers, views and cursors
docs/               Demo and database documentation
.github/workflows/  CI configuration
```

## Security Status

- Passwords use BCrypt-compatible hashes.
- Existing plaintext demo records are migrated at successful login.
- API routes require a server-side authenticated session.
- CORS is restricted to configured local origins.
- Login, database, and production secrets must be managed externally outside source control.

## AI/ML Notes

The risk predictor uses a small synthetic training set for demonstration. It is not a clinically or academically validated decision system. A production version should use historical, governed, privacy-protected university data, cross-validation, fairness review, drift monitoring, and a human review workflow.

## Current Engineering Roadmap

- JWT/service-to-service authentication option
- Student-level endpoint authorization beyond role checks
- PostgreSQL-compatible test profile or Oracle Testcontainers
- Flyway/Liquibase migrations
- React dashboard migration
- Retrained ML model with verified historical outcomes
- Audit dashboards and API observability

## License

This project is intended for educational and portfolio use.

## Screenshots

### Login Page

![Login page](demo/screenshots/login.png)

### Database-Outage Error Handling

![Login database outage](demo/screenshots/login-error.png)

The screenshots above were captured from the live application running locally. Oracle-backed dashboards could not be exercised because no Oracle listener was available during verification.

## Runtime Verification

The Spring Boot application and Python AI service started successfully on ports 5000 and 5001. The application root returned HTTP 200, `/index.html` loaded in a browser, `/api/health` correctly returned HTTP 503 without Oracle, and the chatbot endpoint returned an explicit database connection error rather than silently treating it as success.

See [`TEST_REPORT.md`](TEST_REPORT.md) for executed results and [`PROJECT_AUDIT.md`](PROJECT_AUDIT.md) for remaining limitations.

## Verified Runtime Snapshot (2026-12-25)

- Oracle 21c XE: `UNI_ADMIN` schema available with 45 tables.
- `/api/health`: HTTP 200, database connected.
- Live browser login: `CS001 / 15052003` resolved to student ID `1016` (`Amit Kumar`).
- `/api/auth/me`: returned resolved student profile data.
- Student dashboard: real profile, department, roll number, semester, and overview widgets loaded.
- Optional dashboard APIs with no seeded data or role restrictions remain limitations; see `TEST_REPORT.md`.
