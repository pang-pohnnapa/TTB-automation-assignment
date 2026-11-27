*** Settings ***
Documentation     Q3: REST API GET tests for https://reqres.in/api/users/{id}
...               Since 2025 ReqRes may require a free API key in the x-api-key header.
...               Pass your key with: robot -v REQRES_API_KEY:<your_key> get_user_tests.robot
Library           RequestsLibrary
Library           Collections
Suite Setup       Create ReqRes Session
Suite Teardown    Delete All Sessions

*** Variables ***
${BASE_URL}            https://reqres.in
${REQRES_API_KEY}      reqres-free-v1
${EXISTING_USER_ID}    12
${UNKNOWN_USER_ID}     1234

*** Test Cases ***
Get user profile success
    [Documentation]    Verify GET /api/users/12 returns status 200 and the correct user data
    [Tags]    api    positive
    ${response}=    GET On Session    reqres    /api/users/${EXISTING_USER_ID}    expected_status=200
    Status Should Be    200    ${response}
    ${user}=    Get From Dictionary    ${response.json()}    data
    Should Be Equal As Integers    ${user}[id]    12
    Should Be Equal    ${user}[email]         rachel.howell@reqres.in
    Should Be Equal    ${user}[first_name]    Rachel
    Should Be Equal    ${user}[last_name]     Howell
    Should Be Equal    ${user}[avatar]        https://reqres.in/img/faces/12-image.jpg

Get user profile but user not found
    [Documentation]    Verify GET /api/users/1234 returns status 404 and an empty body {}
    [Tags]    api    negative
    ${response}=    GET On Session    reqres    /api/users/${UNKNOWN_USER_ID}    expected_status=404
    Status Should Be    404    ${response}
    ${body}=    Set Variable    ${response.json()}
    Should Be Empty    ${body}
    Should Be Equal    ${response.text.strip()}    {}

*** Keywords ***
Create ReqRes Session
    ${headers}=    Create Dictionary    Accept=application/json    User-Agent=ttb-automation-tests/1.0
    IF    "${REQRES_API_KEY}" != ""
        Set To Dictionary    ${headers}    x-api-key=${REQRES_API_KEY}
    END
    Create Session    reqres    ${BASE_URL}    headers=${headers}    verify=True
