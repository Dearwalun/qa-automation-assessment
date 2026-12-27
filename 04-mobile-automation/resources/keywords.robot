
*** Settings ***
Library     AppiumLibrary
Resource    locators.robot

*** Variables ***
${APPIUM_URL}         http://127.0.0.1:4723
${PLATFORM_NAME}      Android
${AUTOMATION_NAME}    UiAutomator2
${DEVICE_NAME}        emulator-5554
${APP_ACTIVITY}       com.example.avjindersinghsekhon.toodle.MainActivity

*** Keywords ***

Open Todo Application
    Open Application    ${APPIUM_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    automationName=${AUTOMATION_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    udid=${DEVICE_NAME}
    ...    appPackage=${PACKAGE}
    ...    appActivity=${APP_ACTIVITY}
    ...    noReset=${TRUE}
    Handle Notification Permission
    Wait Until Element Is Visible    ${ADD_TODO_BUTTON}    15s


Close Todo Application
    Close All Applications


Open Add Todo Screen
    Wait Until Element Is Visible    ${ADD_TODO_BUTTON}
    Click Element    ${ADD_TODO_BUTTON}
    Wait Until Element Is Visible    ${TITLE_INPUT}

Enter Todo Title
    [Arguments]    ${title}
    Clear Text    ${TITLE_INPUT}
    Input Text    ${TITLE_INPUT}    ${title}

Save Todo
    Click Element    ${SAVE_BUTTON}
    Wait Until Element Is Visible    ${ADD_TODO_BUTTON}

Cancel Todo
    Click Element    ${CANCEL_BUTTON}
    Wait Until Element Is Visible    ${ADD_TODO_BUTTON}

Create Todo
    [Arguments]    ${title}
    Open Add Todo Screen
    Enter Todo Title    ${title}
    Save Todo

Verify Todo Exists
    [Arguments]    ${title}
    Wait Until Element Is Visible
    ...    xpath=//*[@resource-id="${PACKAGE}:id/toDoListItemTextview" and @text="${title}"]

Verify Todo Does Not Exist
    [Arguments]    ${title}
    Wait Until Page Does Not Contain Element
    ...    xpath=//*[@resource-id="${PACKAGE}:id/toDoListItemTextview" and @text="${title}"]


Open Existing Todo
    [Arguments]    ${title}
    ${locator}=    Set Variable
    ...    xpath=//*[@resource-id="${PACKAGE}:id/toDoListItemTextview" and @text="${title}"]
    Wait Until Element Is Visible    ${locator}
    Click Element    ${locator}
    Wait Until Element Is Visible    ${TITLE_INPUT}

Swipe Todo To Delete
    [Arguments]    ${title}
    ${locator}=    Set Variable
    ...    xpath=//*[@resource-id="${PACKAGE}:id/listItemLinearLayout"][.//*[@text="${title}"]]
    Wait Until Element Is Visible    ${locator}
    ${location}=    Get Element Location    ${locator}
    ${size}=    Get Element Size    ${locator}
    ${start_x}=    Evaluate    int(${location}[x] + ${size}[width] * 0.85)
    ${end_x}=    Evaluate    int(${location}[x] + ${size}[width] * 0.10)
    ${y}=    Evaluate    int(${location}[y] + ${size}[height] / 2)
    Swipe    start_x=${start_x}    start_y=${y}
    ...    end_x=${end_x}    end_y=${y}    duration=400ms

Undo Deleted Todo
    Wait Until Element Is Visible    ${UNDO_BUTTON}    3s
    Click Element    ${UNDO_BUTTON}

Enable Todo Reminder
    Wait Until Element Is Visible    ${REMINDER_SWITCH}
    Click Element    ${REMINDER_SWITCH}
    Wait Until Element Is Visible    ${REMINDER_SUMMARY}


Cleanup Todo
    [Arguments]    ${title}
    ${locator}=    Set Variable
    ...    xpath=//*[@resource-id="${PACKAGE}:id/toDoListItemTextview" and @text="${title}"]
    ${exists}=    Run Keyword And Return Status
    ...    Element Should Be Visible    ${locator}
    IF    ${exists}
        Swipe Todo To Delete    ${title}
        Verify Todo Does Not Exist    ${title}
    END

Handle Notification Permission
    ${visible}=    Run Keyword And Return Status
    ...    Wait Until Element Is Visible    ${NOTIFICATION_ALLOW_BUTTON}    3s
    IF    ${visible}
        Click Element    ${NOTIFICATION_ALLOW_BUTTON}
    END