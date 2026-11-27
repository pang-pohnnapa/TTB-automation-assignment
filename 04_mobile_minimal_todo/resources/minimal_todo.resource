*** Settings ***
Documentation     Keywords and locators for the Minimal-Todo Android app (https://github.com/avjinder/Minimal-Todo)
...               Resource ids are taken from the app source code (res/layout/*.xml).
Library           AppiumLibrary    # tested with robotframework-appiumlibrary 3.x
Library           String

*** Variables ***
${APPIUM_URL}              http://127.0.0.1:4723
${DEVICE_NAME}             Android Emulator
${PLATFORM_VERSION}        ${EMPTY}
${APP_PATH}                ${CURDIR}/../app/minimal-todo.apk
${APP_PACKAGE}             com.avjindersinghsekhon.minimaltodo
${APP_ACTIVITY}            com.example.avjindersinghsekhon.minimaltodo.Main.MainActivity
${PKG}                     ${APP_PACKAGE}:id

# ---------- Main screen ----------
${FAB_ADD_TODO}            id=${PKG}/addToDoItemFAB
${EMPTY_VIEW}              id=${PKG}/toDoEmptyView
${TODO_LIST}               id=${PKG}/toDoRecyclerView
${TODO_ITEM_TITLE}         id=${PKG}/toDoListItemTextview
${TODO_ITEM_TIME}          id=${PKG}/todoListItemTimeTextView
${SNACKBAR_TEXT}           id=${PKG}/snackbar_text
${SNACKBAR_ACTION}         id=${PKG}/snackbar_action
${MENU_MORE_OPTIONS}       accessibility_id=More options
${MENU_SETTINGS}           xpath=//*[@text="Settings"]
${MENU_ABOUT}              xpath=//*[@text="About"]
${TXT_NO_TODOS}            You don't have any todos

# ---------- Add / Edit todo screen ----------
${INPUT_TITLE}             id=${PKG}/userToDoEditText
${INPUT_DESCRIPTION}       id=${PKG}/userToDoDescription
${SWITCH_REMINDER}         id=${PKG}/toDoHasDateSwitchCompat
${INPUT_REMINDER_DATE}     id=${PKG}/newTodoDateEditText
${INPUT_REMINDER_TIME}     id=${PKG}/newTodoTimeEditText
${FAB_SAVE_TODO}           id=${PKG}/makeToDoFloatingActionButton

# ---------- Settings / About ----------
${SETTING_NIGHT_MODE}      xpath=//*[@text="Night Mode"]
${TXT_NIGHT_MODE_ON}       Night mode is on
${TXT_NIGHT_MODE_OFF}      Night mode is off
${ABOUT_VERSION}           id=${PKG}/aboutVersionTextView

*** Keywords ***
# ---------- Setup ----------
Open Minimal Todo App
    [Documentation]    Start a fresh app session (app data is cleared, so every test starts with an empty list)
    Open Application    ${APPIUM_URL}
    ...    platformName=Android
    ...    appium:automationName=UiAutomator2
    ...    appium:deviceName=${DEVICE_NAME}
    ...    appium:platformVersion=${PLATFORM_VERSION}
    ...    appium:app=${APP_PATH}
    ...    appium:appPackage=${APP_PACKAGE}
    ...    appium:appActivity=${APP_ACTIVITY}
    ...    appium:noReset=false
    ...    appium:autoGrantPermissions=true
    ...    appium:newCommandTimeout=120
    Set Appium Timeout    15s
    Main Screen Should Be Shown

Close Minimal Todo App
    Run Keyword If Test Failed    Capture Page Screenshot
    Close Application

Restart Minimal Todo App
    Terminate Application    ${APP_PACKAGE}
    Activate Application     ${APP_PACKAGE}
    Main Screen Should Be Shown

# ---------- Main screen ----------
Main Screen Should Be Shown
    Wait Until Element Is Visible    ${FAB_ADD_TODO}

Empty State Should Be Shown
    Wait Until Element Is Visible    ${EMPTY_VIEW}
    Wait Until Page Contains    ${TXT_NO_TODOS}

Todo Should Be In List
    [Arguments]    ${title}
    Wait Until Element Is Visible    xpath=//*[@resource-id="${PKG}/toDoListItemTextview" and @text="${title}"]

Todo Should Not Be In List
    [Arguments]    ${title}
    Wait Until Page Does Not Contain Element    xpath=//*[@resource-id="${PKG}/toDoListItemTextview" and @text="${title}"]

Todo Count Should Be
    [Arguments]    ${expected}
    ${count}=    Get Matching Xpath Count    //*[@resource-id="${PKG}/toDoListItemTextview"]
    Should Be Equal As Integers    ${count}    ${expected}

Todo Should Show Reminder Time
    [Arguments]    ${title}
    ${row}=    Set Variable    //*[@resource-id="${PKG}/toDoListItemTextview" and @text="${title}"]/..
    Wait Until Element Is Visible    xpath=${row}//*[@resource-id="${PKG}/todoListItemTimeTextView"]
    ${time_text}=    Get Text    xpath=${row}//*[@resource-id="${PKG}/todoListItemTimeTextView"]
    Should Not Be Empty    ${time_text}

Open Todo
    [Arguments]    ${title}
    Click Element    xpath=//*[@resource-id="${PKG}/toDoListItemTextview" and @text="${title}"]
    Add Todo Screen Should Be Shown

Swipe Todo Away
    [Arguments]    ${title}
    [Documentation]    Swipe the todo row from left to right to delete it
    ${locator}=    Set Variable    xpath=//*[@resource-id="${PKG}/toDoListItemTextview" and @text="${title}"]
    ${location}=    Get Element Location    ${locator}
    ${size}=        Get Element Size        ${locator}
    ${y}=           Evaluate    int(${location}[y] + ${size}[height] / 2)
    ${start_x}=     Evaluate    int(${location}[x] + 10)
    ${end_x}=       Evaluate    int(${location}[x] + ${size}[width] + 200)
    Swipe    start_x=${start_x}    start_y=${y}    end_x=${end_x}    end_y=${y}    duration=0.5s

Snackbar Should Show
    [Arguments]    ${message}
    Wait Until Element Is Visible    ${SNACKBAR_TEXT}
    Element Text Should Be    ${SNACKBAR_TEXT}    ${message}

Tap Undo On Snackbar
    Click Element    ${SNACKBAR_ACTION}

# ---------- Add / Edit todo ----------
Tap Add Todo
    Click Element    ${FAB_ADD_TODO}
    Add Todo Screen Should Be Shown

Add Todo Screen Should Be Shown
    Wait Until Element Is Visible    ${INPUT_TITLE}
    Wait Until Element Is Visible    ${FAB_SAVE_TODO}

Enter Todo Title
    [Arguments]    ${title}
    Clear Text    ${INPUT_TITLE}
    Input Text    ${INPUT_TITLE}    ${title}

Enter Todo Description
    [Arguments]    ${description}
    Input Text    ${INPUT_DESCRIPTION}    ${description}
    Hide Keyboard

Turn On Reminder
    [Documentation]    App default reminder = next full hour today (always in the future)
    Click Element    ${SWITCH_REMINDER}
    Wait Until Element Is Visible    ${INPUT_REMINDER_DATE}
    Wait Until Element Is Visible    ${INPUT_REMINDER_TIME}

Save Todo
    Click Element    ${FAB_SAVE_TODO}

Create Todo
    [Arguments]    ${title}    ${description}=${EMPTY}    ${reminder}=${False}
    Tap Add Todo
    Enter Todo Title    ${title}
    IF    "${description}" != ""
        Enter Todo Description    ${description}
    END
    IF    ${reminder}
        Turn On Reminder
    END
    Save Todo
    Main Screen Should Be Shown
    Todo Should Be In List    ${title}

# ---------- Settings / About ----------
Open Menu Item
    [Arguments]    ${menu_item}
    Click Element    ${MENU_MORE_OPTIONS}
    Wait Until Element Is Visible    ${menu_item}
    Click Element    ${menu_item}

Open Settings
    Open Menu Item    ${MENU_SETTINGS}
    Wait Until Element Is Visible    ${SETTING_NIGHT_MODE}

Toggle Night Mode
    Click Element    ${SETTING_NIGHT_MODE}

Open About
    Open Menu Item    ${MENU_ABOUT}
    Wait Until Element Is Visible    ${ABOUT_VERSION}
