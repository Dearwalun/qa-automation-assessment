
# Mobile Automation - Minimal Todo

## Overview

This project demonstrates mobile functional test automation
for the Minimal Todo Android application using Robot Framework
and Appium.

The automated test suite covers seven positive and negative
test scenarios for core Todo functionality.

## Technologies

- Python
- Robot Framework
- Appium
- AppiumLibrary
- UiAutomator2
- Android Studio
- Android Emulator

## Project Structure

    04-mobile-automation/
    ├── resources/
    │   ├── locators.robot
    │   └── keywords.robot
    ├── tests/
    │   └── todo_tests.robot
    ├── requirements.txt
    ├── TEST_COVERAGE.md
    ├── README.md
    └── .gitignore

## Prerequisites

- Python and pip
- Node.js and npm
- Java Development Kit
- Android Studio and Android SDK
- Android Emulator
- Appium Server
- UiAutomator2 Driver

## Installation

Install the Python dependencies:

    python -m pip install -r requirements.txt

Install Appium:

    npm install -g appium

Install the UiAutomator2 driver:

    appium driver install uiautomator2

## Application Setup

1. Download the Minimal Todo application from:

   https://github.com/avjinder/Minimal-Todo

2. Start an Android emulator.

3. Install the bundled APK:

       adb install app-release.apk

   On newer Android versions, the legacy APK may require:

       adb install --bypass-low-target-sdk-block app-release.apk

4. Launch the application and dismiss any Android
   compatibility warning if displayed.

5. Verify the connected emulator:

       adb devices

6. Update DEVICE_NAME in resources/keywords.robot
   if the emulator ID differs.

## Running Tests

Start the Appium server in a separate terminal:

    appium

For Windows PowerShell environments with script restrictions,
use appium.cmd instead.

Navigate to the mobile automation directory and run:

    python -m robot --outputdir results tests/todo_tests.robot

## Running Specific Tests

Run tests by tag:

    python -m robot --outputdir results --include reminder tests/todo_tests.robot

Run a specific test case:

    python -m robot --outputdir results --test "MOB_TC_001*" tests/todo_tests.robot

## Test Reports

Robot Framework generates the following files:

- results/report.html
- results/log.html
- results/output.xml

## Automation Design

- Centralized element locators
- Reusable business-level keywords
- Dynamic test data
- Explicit waits
- Element-relative swipe gestures
- Notification permission handling
- Test data cleanup

## Test Results

| Total | Passed | Failed | Pass Rate |
|---:|---:|---:|---:|
| 7 | 7 | 0 | 100% |

For detailed test scenarios and limitations,
see [TEST_COVERAGE.md](TEST_COVERAGE.md).
