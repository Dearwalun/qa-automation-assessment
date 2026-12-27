
# API Automation Testing

## Overview
Automated API tests for the ReqRes REST API using TypeScript and Playwright Test.

## Test Scenarios

| Test Case | Endpoint | Expected Status |
|---|---|---|
| Get existing user | GET /api/users/12 | 200 OK |
| Get non-existing user | GET /api/users/1234 | 404 Not Found |

## Validations
- HTTP response status code
- Response body
- User ID, email, first name, last name, and avatar for an existing user
- Empty JSON object for a non-existing user

## Technologies
- TypeScript
- Playwright Test

## How to Run

Install dependencies:

```bash
npm install
```

Run API tests:

```bash
npx playwright test
```
