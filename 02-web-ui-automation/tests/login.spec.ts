import { test, expect } from '@playwright/test';

const BASE_URL = 'http://the-internet.herokuapp.com/login';

test.describe('Login Functionality', () => {

  test('should login successfully with valid credentials', async ({ page }) => {
    await page.goto(BASE_URL);

    await page.locator('#username').fill('tomsmith');
    await page.locator('#password').fill('SuperSecretPassword!');

    await page.locator('button[type="submit"]').click();

    await expect(page.locator('#flash'))
      .toContainText('You logged into a secure area!');

    await expect(page.locator('a[href="/logout"]')).toBeVisible();
  });

  test('should show error when password is incorrect', async ({ page }) => {
    await page.goto(BASE_URL);

    await page.locator('#username').fill('tomsmith');
    await page.locator('#password').fill('WrongPassword123');

    await page.locator('button[type="submit"]').click();

    await expect(page.locator('#flash'))
      .toContainText('Your password is invalid!');
  });

  test('should show error when username is incorrect', async ({ page }) => {
    await page.goto(BASE_URL);

    await page.locator('#username').fill('wronguser');
    await page.locator('#password').fill('SuperSecretPassword!');

    await page.locator('button[type="submit"]').click();

    await expect(page.locator('#flash'))
      .toContainText('Your username is invalid!');
  });

});