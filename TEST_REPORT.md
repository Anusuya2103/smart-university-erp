# Test Report

## Test Summary

| Suite | Executed | Result | Notes |
|---|---|---|---|
| Maven/JUnit | Yes | Passed | 1 password-encoding test passed |
| Python pytest | Yes | Passed | 7 tests passed |
| Spring runtime | Yes | Started successfully | Root and static UI were reachable |
| Oracle health/runtime | Yes | Unavailable | No listener at `localhost:1521` |
| AI runtime | Yes | Partially verified | Flask service started; database-backed chatbot response failed because Oracle was unavailable |
| Browser login UI | Yes | Verified | Login page loaded and screenshot captured |
| Browser invalid-login | Yes | Verified | Invalid login returned a clear authentication-service-unavailable 503 response and screenshot |
| Oracle CRUD workflows | No | Not executed | Oracle container/listener was unavailable |
| Role dashboard workflows | No | Not executed | Authentication and data workflows require Oracle |

## Automated Test Cases

### Java

| Test | Purpose | Result |
|---|---|---|
| `PasswordEncodingTest.encodedPasswordMatchesAndRejectsWrongPassword` | Verify BCrypt-compatible encode/match behavior | Passed |

### Python

| Test | Purpose | Result |
|---|---|---|
| `test_detects_academic_intent` | Verify academic intent matching | Passed |
| `test_detects_fee_intent` | Verify fee intent matching | Passed |
| `test_unknown_intent_falls_back` | Verify unknown intent handling | Passed |
| `test_chat_endpoint_rejects_missing_json` | Verify malformed Flask request handling | Passed |
| `test_high_risk_profile` | Verify high-risk synthetic input behavior | Passed |
| `test_low_risk_profile` | Verify low-risk synthetic input behavior | Passed |
| `test_invalid_attendance_is_rejected` | Verify out-of-range model input rejection | Passed |

## Runtime Verification

### Spring Boot

- Spring Boot process started successfully on port 5000.
- `/` returned HTTP 200 and application metadata.
- `/index.html` loaded in the browser.
- `/api/health` returned HTTP 503 when Oracle was unavailable, confirming that the health endpoint does not fabricate database connectivity.
- An invalid login attempt initially returned HTTP 500 while the database listener was unavailable; the login controller was corrected to return a database-unavailable/503 response.

### AI Service

- Flask AI service started on port 5001.
- A live chatbot request was executed.
- The service returned an explicit database connection error because Oracle was not listening.
- The Flask test suite verified malformed request handling and intent/risk behavior without requiring Oracle.

### Browser

- Genuine login screenshot: `demo/screenshots/login.png`
- Genuine database-outage login error screenshot: `demo/screenshots/login-error.png`

## Known Test Limitations

- No Oracle container/listener was available during runtime verification.
- No real seed-data authentication session was executed.
- No database CRUD or role dashboard workflow was claimed as passed.
- The risk model uses synthetic training data and is not an evaluated real-world academic outcome model.
- The recorded demo covers the student login and dashboard flow; multi-role end-to-end recording remains to be performed.

## Final Notes

- Java Maven suite: 1 test passed.
- Python pytest suite: 7 tests passed.
- Live invalid login request: HTTP 503 with `Authentication service temporarily unavailable` behavior after Oracle was confirmed unavailable.

## Transformation Verification Update — 2026-12-25

| Check | Executed result |
|---|---|
| Oracle 21c XE schema | Passed — 45 tables found in `UNI_ADMIN` |
| Spring health endpoint | Passed — HTTP 200 with `database: connected` |
| Student login | Passed — `CS001` resolved to actual student ID `1016`, `Amit Kumar` |
| Session identity `/api/auth/me` | Passed — returned resolved student profile and ref ID |
| Student dashboard | Passed — browser loaded profile, semester, department, and overview widgets |
| Python suite | Passed — 7 tests |
| Java suite | Passed — 1 test |

A browser walkthrough confirmed student login and the student dashboard loaded real Oracle-backed profile data. API 403 responses observed for some optional widgets indicate endpoints were protected or not seeded, and are recorded rather than presented as successful features.
