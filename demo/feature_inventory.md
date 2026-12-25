# Implemented Feature Inventory

## Fully implemented and runtime-demonstrated

| Feature | Evidence |
|---|---|
| Session login/logout | Live role login and `/api/auth/me` |
| Student overview | Oracle-backed profile and dashboard load |
| Student results | Live results page |
| Student transcript and arrears | Live transcript page |
| Student fees | Live fee page |
| Timetable | Live timetable page |
| Library | Live library page |
| Clubs and achievements | Live club and achievement pages |
| Events | Live events page |
| Grievance UI | Live grievance form and history page |
| Transport, medical and admission | Live student sections |
| Admin overview | Live dashboard summary |
| Student/faculty/course/fee/placement views | Live admin sections |
| Principal overview and reporting | Live principal sections |
| Faculty/HOD dashboard | Live faculty login and dashboard |
| AI risk analysis | Python predictor and live UI section |
| Oracle health check | `/api/health` with real query |

## Implemented but not fully verified in every end-to-end mutation

- Student grievance submission lifecycle
- Club and event registration mutations
- Student creation mutation
- Fee payment mutation
- Grievance resolution by administration

## Partial or limited

- Static frontend maintainability
- Synthetic AI training data
- Cross-entity ownership authorization is not fully tested
- Database migration tooling is not yet a full Flyway/Liquibase setup

## Not demonstrated

- Production deployment
- Historical-model accuracy metrics
- Genuine commercial performance claims
