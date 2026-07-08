*** Settings ***
Library     SeleniumLibrary
Resource    login_page.resource

*** Variables ***
${URL}         https://www.saucedemo.com
${BROWSER}     chrome
${MSG_ERROR}   css:.error-message-container

*** Test Cases ***
Login Exitoso Con Usuario Valido
    Abrir Sitio Swag Labs
    Ingresar Credenciales    standard_user    secret_sauce
    Verificar Login Exitoso
    [Teardown]    Close Browser

Login Fallido Con Usuario Bloqueado
    Abrir Sitio Swag Labs
    Ingresar Credenciales    locked_out_user    secret_sauce
    Verificar Mensaje De Error
    [Teardown]    Close Browser

*** Keywords ***
Abrir Sitio Swag Labs
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

Ingresar Credenciales
    [Arguments]    ${username}    ${password}
    Wait Until Element Is Visible    id=user-name    timeout=5s
    Input Text    id=user-name    ${username}
    Input Text    id=password     ${password}
    Click Button    id=login-button

Verificar Login Exitoso
    Wait Until Page Contains    Products    timeout=5s

Verificar Mensaje De Error
    Wait Until Element Is Visible    ${MSG_ERROR}    timeout=5s