# Web UI Automation – Login Tests

## Overview
This project contains automated UI tests for the login functionality of [The Internet](http://the-internet.herokuapp.com/login) using Playwright and TypeScript.

## Test Scenarios

| Test Case | Description | Expected Result |
|---|---|---|
| Valid Login | Login with valid username and password | Successful login message and Logout button are displayed |
| Invalid Password | Login with an incorrect password | Password error message is displayed |
| Invalid Username | Login with an incorrect username | Username error message is displayed |

## Technologies
- TypeScript
- Playwright Test
- Chromium

## Installation

```bash
npm install
npx playwright install chromium
```

## Run Tests

```bash
npx playwright test
```

## View HTML Report

```bash
npx playwright show-report
```

## Project Structure

```text
02-web-ui-automation/
├── tests/
│   └── login.spec.ts
├── playwright.config.ts
├── package.json
├── package-lock.json
└── README.md
```
