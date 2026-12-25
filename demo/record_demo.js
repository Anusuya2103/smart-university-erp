const { chromium } = require('playwright');

(async () => {
  const browser = await chromium.launch({ headless: true });
  const context = await browser.newContext({
    viewport: { width: 1280, height: 720 },
    recordVideo: { dir: 'demo/recordings', size: { width: 1280, height: 720 } }
  });
  const page = await context.newPage();

  await page.goto('http://localhost:5000/index.html', { waitUntil: 'networkidle' });
  await page.waitForTimeout(2500);
  await page.selectOption('#role', 'student');
  await page.fill('#userId', 'CS001');
  await page.fill('#password', '15052003');
  await page.waitForTimeout(1200);
  await page.click('#loginBtn');
  await page.waitForURL('**/pages/student_dashboard.html', { timeout: 10000 });
  await page.waitForLoadState('networkidle');
  await page.waitForTimeout(2500);

  await page.click('a[href="#results"]');
  await page.waitForTimeout(2500);
  await page.click('a[href="#fees"]');
  await page.waitForTimeout(2500);
  await page.click('a[href="#overview"]');
  await page.waitForTimeout(2500);

  await browser.close();
})();
