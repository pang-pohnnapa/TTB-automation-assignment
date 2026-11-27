*** Settings ***
Documentation     Q2: Login tests for http://the-internet.herokuapp.com/login
Resource          resources/login_page.resource
Test Setup        Open Browser To Login Page
Test Teardown     Close Browser

*** Variables ***
${VALID_USERNAME}       tomsmith
${VALID_PASSWORD}       SuperSecretPassword!
${WRONG_PASSWORD}       Password!
${UNKNOWN_USERNAME}     tomholland

*** Test Cases ***
Login success
    [Documentation]    Verify users can login successfully with a correct username and password, then logout
    [Tags]    login    positive
    Login Page Should Be Shown
    Login With Credentials    ${VALID_USERNAME}    ${VALID_PASSWORD}
    Secure Area Should Be Shown
    Flash Message Should Contain    You logged into a secure area!
    Logout
    Login Page Should Be Shown
    Flash Message Should Contain    You logged out of the secure area!

Login failed - Password incorrect
    [Documentation]    Verify users cannot login with a correct username but wrong password
    [Tags]    login    negative
    Login Page Should Be Shown
    Login With Credentials    ${VALID_USERNAME}    ${WRONG_PASSWORD}
    Login Page Should Be Shown
    Flash Message Should Contain    Your password is invalid!

Login failed - Username not found
    [Documentation]    Verify users cannot login with a username that does not exist
    [Tags]    login    negative
    Login Page Should Be Shown
    Login With Credentials    ${UNKNOWN_USERNAME}    ${WRONG_PASSWORD}
    Login Page Should Be Shown
    Flash Message Should Contain    Your username is invalid!
