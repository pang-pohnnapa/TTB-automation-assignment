*** Settings ***
Documentation     Q4: Automated tests for the Minimal-Todo Android app (Robot Framework + Appium)
...               Test case details: ../TEST_CASES.md
Resource          ../resources/minimal_todo.resource
Test Setup        Open Minimal Todo App
Test Teardown     Close Minimal Todo App

*** Variables ***
${TITLE_1}        Buy groceries
${TITLE_2}        Pay electricity bill
${DESCRIPTION}    Milk, eggs and bread
${TITLE_EDIT}     Buy groceries and fruits

*** Test Cases ***
TC_MOB_01 Empty state is shown on first launch
    [Tags]    smoke    main
    Empty State Should Be Shown

TC_MOB_02 Add todo with title only
    [Tags]    smoke    add
    Create Todo    ${TITLE_1}
    Todo Count Should Be    1
    Page Should Not Contain Text    ${TXT_NO_TODOS}

TC_MOB_03 Add todo with title and description
    [Tags]    add
    Create Todo    ${TITLE_1}    description=${DESCRIPTION}
    Open Todo    ${TITLE_1}
    Element Text Should Be    ${INPUT_DESCRIPTION}    ${DESCRIPTION}

TC_MOB_04 Cannot save todo without title
    [Tags]    add    negative
    Tap Add Todo
    Save Todo
    Add Todo Screen Should Be Shown
    Go Back
    Main Screen Should Be Shown
    Empty State Should Be Shown

TC_MOB_05 Add todo with reminder shows reminder time in list
    [Tags]    add    reminder
    Create Todo    ${TITLE_2}    reminder=${True}
    Todo Should Show Reminder Time    ${TITLE_2}

TC_MOB_06 Add multiple todos
    [Tags]    add
    Create Todo    ${TITLE_1}
    Create Todo    ${TITLE_2}
    Todo Count Should Be    2

TC_MOB_07 Edit todo title
    [Tags]    edit
    Create Todo    ${TITLE_1}
    Open Todo    ${TITLE_1}
    Enter Todo Title    ${TITLE_EDIT}
    Save Todo
    Todo Should Be In List    ${TITLE_EDIT}
    Todo Should Not Be In List    ${TITLE_1}
    Todo Count Should Be    1

TC_MOB_08 Delete todo by swipe
    [Tags]    delete
    Create Todo    ${TITLE_1}
    Swipe Todo Away    ${TITLE_1}
    Snackbar Should Show    Deleted Todo
    Todo Should Not Be In List    ${TITLE_1}
    Empty State Should Be Shown

TC_MOB_09 Undo delete restores todo
    [Tags]    delete
    Create Todo    ${TITLE_1}
    Swipe Todo Away    ${TITLE_1}
    Snackbar Should Show    Deleted Todo
    Tap Undo On Snackbar
    Todo Should Be In List    ${TITLE_1}
    Todo Count Should Be    1

TC_MOB_10 Todos are kept after app restart
    [Tags]    persistence
    Create Todo    ${TITLE_1}
    Create Todo    ${TITLE_2}
    Restart Minimal Todo App
    Todo Should Be In List    ${TITLE_1}
    Todo Should Be In List    ${TITLE_2}

TC_MOB_11 Turn night mode on and off in Settings
    [Tags]    settings
    Open Settings
    Toggle Night Mode
    Wait Until Page Contains    ${TXT_NIGHT_MODE_ON}
    Toggle Night Mode
    Wait Until Page Contains    ${TXT_NIGHT_MODE_OFF}

TC_MOB_12 About screen shows app version
    [Tags]    about
    Open About
    ${version}=    Get Text    ${ABOUT_VERSION}
    Should Start With    ${version}    Version
