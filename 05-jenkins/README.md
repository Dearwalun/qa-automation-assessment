
# Jenkins Automation Pipeline

## Overview

This Jenkins pipeline automates the execution of Web UI
and REST API tests using Playwright.

## Pipeline Stages

1. Checkout Code From Git
   - Retrieve the automation source code from GitHub.

2. Run Test Automate
   - Install project dependencies.
   - Install the Chromium browser.
   - Execute Web UI and REST API automated tests.
   - Generate JUnit XML test reports.

3. Send Result To Jenkins
   - Publish test results using the Jenkins JUnit plugin.
   - Archive test report files.

## Prerequisites

- Jenkins with Pipeline, Git and JUnit plugins
- Windows Jenkins agent
- Git
- Node.js and npm
- Internet access

## Jenkins Configuration

1. Create a new Pipeline job.
2. Select Pipeline script from SCM.
3. Select Git as the SCM.
4. Configure the repository URL and credentials if required.
5. Set the branch to main.
6. Set the Script Path to 05-jenkins/Jenkinsfile.
7. Select Build Now.

## Scope and Limitations

The pipeline includes Web UI and REST API automation.

Mobile automation is excluded because it requires a
separate Android emulator and Appium environment.

The Jenkinsfile has been prepared for a Windows agent.
Pipeline execution has not been verified on a live
Jenkins server.