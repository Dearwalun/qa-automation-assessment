
# Mobile Automation - Test Coverage

## 1. Objective

Validate the core functionality of the Minimal Todo Android
application using Robot Framework and Appium.

## 2. Application Under Test

- Application: Minimal Todo
- Platform: Android
- Source: https://github.com/avjinder/Minimal-Todo

## 3. Test Scope

### In Scope

- Todo creation
- Empty title handling
- Todo editing
- Todo deletion
- Undo deletion
- Reminder configuration and persistence
- Cancellation of Todo creation

### Out of Scope

- Notification delivery
- Custom date and time picker interactions
- Performance testing
- Security testing
- Cross-device compatibility testing

## 4. Test Scenarios

| Test Case ID | Scenario | Type | Expected Result | Status |
|---|---|---|---|---|
| MOB_TC_001 | Create Todo with an empty title | Negative | No new Todo is created | PASS |
| MOB_TC_002 | Create Todo with a valid title | Positive | The new Todo is displayed | PASS |
| MOB_TC_003 | Edit an existing Todo | Positive | The updated title is displayed and the original title is no longer present | PASS |
| MOB_TC_004 | Delete an existing Todo | Positive | The Todo is removed and a deletion message is displayed | PASS |
| MOB_TC_005 | Undo a deleted Todo | Positive | The deleted Todo is restored | PASS |
| MOB_TC_006 | Create Todo with a reminder | Positive | The reminder is saved and retained when the Todo is reopened | PASS |
| MOB_TC_007 | Cancel Todo creation | Negative | The unsaved Todo is not created | PASS |

## 5. Test Design Approach

- Positive and negative testing
- Functional scenario-based testing
- Independent test data preparation
- Dynamic test data generation
- Reusable keywords
- Element-based locators
- Explicit waits
- Element-relative swipe gestures
- Test data cleanup

## 6. Test Execution Summary

| Metric | Result |
|---|---:|
| Total Test Cases | 7 |
| Passed | 7 |
| Failed | 0 |
| Pass Rate | 100% |

All seven automated test cases passed during the final
test suite execution.

## 7. Known Limitations

- Testing was performed on a single Android emulator.
- Reminder testing validates the default reminder configuration
  and persistence, not actual notification delivery.
- The application targets an older Android SDK and may display
  compatibility warnings on newer Android versions.
- Test data cleanup is designed for normal execution and may
  require manual intervention after an unexpected setup failure.
