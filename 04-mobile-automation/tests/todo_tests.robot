
*** Settings ***
Resource          ../resources/keywords.robot
Library           String
Test Setup        Open Todo Application
Test Teardown     Close Todo Application

*** Test Cases ***
MOB_TC_001 - Create Todo With Empty Title
    [Tags]    negative    create
    ${before}=    Get Matching Xpath Count
    ...    //*[@resource-id="${PACKAGE}:id/toDoListItemTextview"]
    Open Add Todo Screen
    Save Todo
    ${after}=    Get Matching Xpath Count
    ...    //*[@resource-id="${PACKAGE}:id/toDoListItemTextview"]
    Should Be Equal As Integers    ${before}    ${after}

MOB_TC_002 - Create Todo With Valid Title
    [Tags]    positive    create
    ${suffix}=    Generate Random String    6    [NUMBERS]
    ${title}=    Set Variable    Create Todo ${suffix}
    Create Todo    ${title}
    Verify Todo Exists    ${title}

MOB_TC_003 - Edit Existing Todo
    [Tags]    positive    edit
    ${suffix}=    Generate Random String    6    [NUMBERS]
    ${old_title}=    Set Variable    Original Todo ${suffix}
    ${new_title}=    Set Variable    Updated Todo ${suffix}
    Create Todo    ${old_title}
    Open Existing Todo    ${old_title}
    Enter Todo Title    ${new_title}
    Save Todo
    Verify Todo Exists    ${new_title}
    Verify Todo Does Not Exist    ${old_title}

MOB_TC_004 - Delete Existing Todo
    [Tags]    positive    delete
    ${suffix}=    Generate Random String    6    [NUMBERS]
    ${title}=    Set Variable    Delete Todo ${suffix}
    Create Todo    ${title}
    Swipe Todo To Delete    ${title}
    Wait Until Element Is Visible    ${DELETE_MESSAGE}    3s
    Element Text Should Be    ${DELETE_MESSAGE}    Deleted Todo
    Verify Todo Does Not Exist    ${title}

MOB_TC_005 - Undo Deleted Todo
    [Tags]    positive    undo
    ${suffix}=    Generate Random String    6    [NUMBERS]
    ${title}=    Set Variable    Undo Todo ${suffix}
    Create Todo    ${title}
    Swipe Todo To Delete    ${title}
    Undo Deleted Todo
    Verify Todo Exists    ${title}

MOB_TC_006 - Create Todo With Reminder
    [Tags]    positive    reminder
    ${suffix}=    Generate Random String    6    [NUMBERS]
    ${title}=    Set Variable    Reminder Todo ${suffix}
    Open Add Todo Screen
    Enter Todo Title    ${title}
    Enable Todo Reminder
    ${expected_summary}=    Get Text    ${REMINDER_SUMMARY}
    Should Contain    ${expected_summary}    Reminder set for
    Save Todo
    Verify Todo Exists    ${title}
    Open Existing Todo    ${title}
    ${checked}=    Get Element Attribute    ${REMINDER_SWITCH}    checked
    Should Be Equal As Strings    ${checked}    true
    ${actual_summary}=    Get Text    ${REMINDER_SUMMARY}
    Should Be Equal    ${actual_summary}    ${expected_summary}
    Cancel Todo

MOB_TC_007 - Cancel Todo Creation
    [Tags]    negative    cancel
    ${suffix}=    Generate Random String    6    [NUMBERS]
    ${title}=    Set Variable    Cancel Todo ${suffix}
    Open Add Todo Screen
    Enter Todo Title    ${title}
    Cancel Todo
    Verify Todo Does Not Exist    ${title}