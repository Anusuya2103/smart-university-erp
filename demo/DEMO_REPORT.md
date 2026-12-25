# Complete Product Demonstration Report

## Video

- File: `demo/product_demo.mp4`
- Duration: 406.95 seconds (approximately 6:47)
- Resolution: 1920×1080
- Frame rate: 30 FPS
- Video codec: H.264
- Audio codec: AAC
- Thumbnail: `demo/thumbnail.png`

## Demonstrated workflows

- Login page and invalid credential handling
- Student authentication and profile resolution
- Student overview
- Results and transcript
- Fees and timetable
- Library, clubs, achievements and events
- Grievances
- Transport, medical and admission sections
- Admin overview and record/report sections
- AI risk section
- Principal overview and reporting sections
- Faculty/HOD login and dashboard

## Recording and verification

The source walkthrough was captured with Playwright Chromium against the real application on `http://localhost:5000` with the Oracle database connected. The recording includes title and architecture cards and a synchronized synthesized narration.

The Oracle-backed login resolved `CS001` to student ID `1016`. The application health endpoint reported database connected. Java tests passed 1 test and Python tests passed 7 tests.

## Known limitations

- The demo does not expose passwords or private information.
- The video does not claim that mutation workflows with only seeded or partial data were fully verified.
- The AI model uses synthetic training data and is not a clinically or academically validated predictor.
- The live recording includes only workflows and endpoints verified in the local environment.
