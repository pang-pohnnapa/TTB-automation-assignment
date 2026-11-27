*** Settings ***
Documentation     Page object for http://the-internet.herokuapp.com/login
Library           SeleniumLibrary

*** Variables ***
${LOGIN_URL}          http://the-internet.herokuapp.com/login
${BROWSER}            chrome
${HEADLESS}           False
${INPUT_USERNAME}     id=username
${INPUT_PASSWORD}     id=password
${BTN_LOGIN}          css=button[type="submit"]
${BTN_LOGOUT}         css=a[href="/logout"]
${FLASH_MESSAGE}      id=flash
${PAGE_HEADER}        css=div.example h2

*** Keywords ***
Open Browser To Login Page
    IF    ${HEADLESS}
        Open Browser    ${LOGIN_URL}    headlesschrome
    ELSE
        Open Browser    ${LOGIN_URL}    ${BROWSER}
    END
    Maximize Browser Window
    Set Selenium Timeout    10s

Login Page Should Be Shown
    Wait Until Location Contains    /login
    Element Text Should Be    ${PAGE_HEADER}    Login Page
    Element Should Be Visible    ${INPUT_USERNAME}
    Element Should Be Visible    ${INPUT_PASSWORD}

Login With Credentials
    [Arguments]    ${username}    ${password}
    Input Text        ${INPUT_USERNAME}    ${username}
    Input Password    ${INPUT_PASSWORD}    ${password}
    Click Button      ${BTN_LOGIN}

Flash Message Should Contain
    [Arguments]    ${expected_message}
    Wait Until Element Is Visible    ${FLASH_MESSAGE}
    Element Should Contain    ${FLASH_MESSAGE}    ${expected_message}

Secure Area Should Be Shown
    Wait Until Location Contains    /secure
    Element Should Be Visible    ${BTN_LOGOUT}

Logout
    Click Element    ${BTN_LOGOUT}
