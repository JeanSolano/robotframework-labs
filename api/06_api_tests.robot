*** Settings ***
Library    RequestsLibrary
Library    Collections
Library    BuiltIn


*** Variables ***
${BASE_URL}    https://dummyjson.com


*** Test Cases ***
Obtener Lista De Usuarios
    Create Session    dummy    ${BASE_URL}
    ${response}=    Get On Session    dummy    url=/users?limit=5&skip=5
    Should Be Equal As Integers    ${response.status_code}    200
    ${json}=    Set Variable    ${response.json()}
    Should Be True    ${json['total']} > 0

Crear Nuevo Usuario
    Create Session    dummy    ${BASE_URL}
    &{payload}=    Create Dictionary    firstName=Carlos    age=${30}
    ${response}=    Post On Session    dummy    /users/add    json=${payload}
    Should Be Equal As Integers    ${response.status_code}    201
    ${json}=    Set Variable    ${response.json()}
    Should Be Equal    ${json['firstName']}    Carlos

Obtener Usuario Inexistente
    Create Session    dummy    ${BASE_URL}
    ${response}=    Get On Session    dummy    url=/users/9999    expected_status=404
    Should Be Equal As Integers    ${response.status_code}    404
