const { chromium } = require('playwright');
const fs = require('fs');

async function overlay(page, text) {
  await page.evaluate((label) => {
    let el = document.getElementById('demoSceneOverlay');
    if (!el) {
      el = document.createElement('div');
      el.id = 'demoSceneOverlay';
      el.style.cssText = 'position:fixed;z-index:999999;top:20px;left:20px;max-width:520px;padding:10px 16px;border-radius:8px;background:rgba(18,55,105,.94);color:white;font:700 20px/1.2 Arial,sans-serif;box-shadow:0 4px 16px rgba(0,0,0,.25)';
      document.body.appendChild(el);
    }
    el.textContent = label;
  }, text);
}

async function login(page, role, username, password) {
  await page.goto('http://localhost:5000/index.html', { waitUntil: 'domcontentloaded' });
  await page.evaluate(() => document.querySelector('.demo-creds')?.remove());
  await page.selectOption('#role', role);
  await page.fill('#userId', username);
  await page.fill('#password', password);
  await page.click('#loginBtn');
  await page.waitForTimeout(1800);
}

async function clickSection(page, hash) {
  await page.click(`.sidebar-nav a[href="${hash}"]`);
  await page.waitForTimeout(1200);
}

(async () => {
  fs.mkdirSync('demo/recordings', { recursive: true });
  fs.mkdirSync('demo/screenshots', { recursive: true });

  const browser = await chromium.launch({ headless: true });
  const context = await browser.newContext({
    viewport: { width: 1920, height: 1080 },
    deviceScaleFactor: 1,
    recordVideo: { dir: 'demo/recordings', size: { width: 1920, height: 1080 } }
  });
  const page = await context.newPage();

  // Scene 1: genuine login page
  await page.goto('http://localhost:5000/index.html', { waitUntil: 'domcontentloaded' });
  await page.evaluate(() => document.querySelector('.demo-creds')?.remove());
  await overlay(page, 'Smart University ERP — Product Demonstration');
  await page.screenshot({ path: 'demo/screenshots/overview.png', fullPage: true });
  await page.waitForTimeout(7000);

  // Scene 2: real validation/error handling
  await overlay(page, 'Authentication: incorrect credentials');
  await page.selectOption('#role', 'student');
  await page.fill('#userId', 'CS001');
  await page.fill('#password', 'not-a-real-password');
  await page.click('#loginBtn');
  await page.waitForTimeout(3000);
  await page.screenshot({ path: 'demo/screenshots/feature_1.png', fullPage: true });

  // Scene 3: student login and overview
  await overlay(page, 'Student Experience — Login and Overview');
  await page.fill('#password', '15052003');
  await page.click('#loginBtn');
  await page.waitForURL('**/pages/student_dashboard.html', { timeout: 10000 });
  await page.waitForLoadState('domcontentloaded');
  await overlay(page, 'Student Dashboard — Real Oracle Profile');
  await page.waitForTimeout(6000);
  await page.screenshot({ path: 'demo/screenshots/feature_2.png', fullPage: true });

  // Student features with real data
  await overlay(page, 'Student Feature: Results and Academic Performance');
  await clickSection(page, '#results');
  await page.waitForTimeout(8000);

  await overlay(page, 'Student Feature: Full Academic Transcript');
  await clickSection(page, '#transcript');
  await page.waitForTimeout(7000);

  await overlay(page, 'Student Feature: Fee Status and Payment History');
  await clickSection(page, '#fees');
  await page.waitForTimeout(7000);

  await overlay(page, 'Student Feature: Timetable');
  await clickSection(page, '#timetable');
  await page.waitForTimeout(7000);

  await overlay(page, 'Student Feature: Library and Borrowed Materials');
  await clickSection(page, '#library');
  await page.waitForTimeout(7000);

  await overlay(page, 'Student Feature: Clubs, Events and Achievements');
  await clickSection(page, '#clubs');
  await page.waitForTimeout(6000);
  await clickSection(page, '#achievements');
  await page.waitForTimeout(6000);
  await clickSection(page, '#events');
  await page.waitForTimeout(6000);

  await overlay(page, 'Student Feature: Grievance Submission and Tracking');
  await clickSection(page, '#grievances');
  await page.waitForTimeout(7000);

  await overlay(page, 'Student Feature: Transport, Medical and Admission');
  await clickSection(page, '#transport');
  await page.waitForTimeout(5000);
  await clickSection(page, '#medical');
  await page.waitForTimeout(5000);
  await clickSection(page, '#counselling');
  await page.waitForTimeout(6000);

  // Admin role
  await overlay(page, 'Administration Experience');
  await login(page, 'admin', 'admin', 'admin@2025');
  await page.waitForURL('**/pages/admin_panel.html', { timeout: 10000 });
  await page.waitForLoadState('domcontentloaded');
  await overlay(page, 'Admin Dashboard — University Operations');
  await page.waitForTimeout(7000);
  await page.screenshot({ path: 'demo/screenshots/feature_3.png', fullPage: true });

  await overlay(page, 'Administration: Student Records and Management');
  await clickSection(page, '#students');
  await page.waitForTimeout(7000);

  await overlay(page, 'Administration: Faculty and Department Resources');
  await clickSection(page, '#faculty');
  await page.waitForTimeout(6000);

  await overlay(page, 'Administration: At-Risk and Fee Defaulter Analysis');
  await clickSection(page, '#at-risk');
  await page.waitForTimeout(6000);
  await clickSection(page, '#defaulters');
  await page.waitForTimeout(6000);

  await overlay(page, 'Administration: Courses, Toppers and Placements');
  await clickSection(page, '#courses');
  await page.waitForTimeout(6000);
  await clickSection(page, '#toppers');
  await page.waitForTimeout(6000);
  await clickSection(page, '#placements');
  await page.waitForTimeout(7000);

  await overlay(page, 'AI Implementation: Student Risk Analysis');
  await clickSection(page, '#ai-risk');
  await page.waitForTimeout(9000);
  await page.screenshot({ path: 'demo/screenshots/results.png', fullPage: true });

  // Principal role
  await overlay(page, 'Principal Experience');
  await login(page, 'principal', 'principal', 'principal@2025');
  await page.waitForURL('**/pages/principal_dashboard.html', { timeout: 10000 });
  await page.waitForLoadState('domcontentloaded');
  await overlay(page, 'Principal Dashboard — University Executive Overview');
  await page.waitForTimeout(8000);

  await overlay(page, 'Principal: Departments and Academic Performance');
  await clickSection(page, '#departments');
  await page.waitForTimeout(7000);
  await clickSection(page, '#academics');
  await page.waitForTimeout(7000);

  await overlay(page, 'Principal: Placements and Student Achievements');
  await clickSection(page, '#placements');
  await page.waitForTimeout(7000);
  await clickSection(page, '#achievements');
  await page.waitForTimeout(7000);

  await overlay(page, 'Principal: Financial Overview');
  await clickSection(page, '#finance');
  await page.waitForTimeout(7000);

  await overlay(page, 'Principal: AI Risk Insights and Intervention Priorities');
  await clickSection(page, '#ai-insights');
  await page.waitForTimeout(9000);

  // Faculty/HOD role
  await overlay(page, 'Faculty and HOD Experience');
  await login(page, 'faculty', 'EMP201', 'EMP201@2025');
  await page.waitForURL('**/pages/faculty_dashboard.html', { timeout: 10000 });
  await page.waitForLoadState('domcontentloaded');
  await overlay(page, 'Faculty Dashboard — Assigned Academic Workflows');
  await page.waitForTimeout(9000);

  await overlay(page, 'Technical Results: Spring Boot + Oracle + Python AI');
  await page.waitForTimeout(7000);
  await overlay(page, 'Current Limitation: Real-world AI requires historical outcomes');
  await page.waitForTimeout(7000);

  await overlay(page, 'Smart University ERP — Complete implementation overview');
  await page.waitForTimeout(7000);

  await browser.close();
})();
