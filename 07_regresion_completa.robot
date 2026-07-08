*** Settings ***
Documentation    Suite de regresion integradora: combina pruebas de API (DummyJSON)
...              y de UI (SauceDemo) en una sola ejecucion. Pensada para correr
...              tanto en local como en el pipeline de GitHub Actions (Chrome headless).
Library          RequestsLibrary
Library          SeleniumLibrary
Library          Collections
Suite Setup      Preparar Entorno De Regresion
Suite Teardown   Limpiar Entorno De Regresion
Test Tags        regresion


*** Variables ***
${API_URL}       https://dummyjson.com
${UI_URL}        https://www.saucedemo.com
# Opciones para ejecutar Chrome sin interfaz grafica (necesario en CI).
${CHROME_OPTS}    add_argument("--headless=new"); add_argument("--no-sandbox"); add_argument("--disable-dev-shm-usage"); add_argument("--window-size=1920,1080")


*** Test Cases ***
Regresion API - Listar Usuarios
    [Documentation]    Verifica que el endpoint de listado responde 200 y trae usuarios.
    ${response}=    Get On Session    api    url=/users?limit=5&skip=5
    Should Be Equal As Integers    ${response.status_code}    200
    ${json}=    Set Variable    ${response.json()}
    Should Be True    ${json['total']} > 0

Regresion API - Crear Usuario
    [Documentation]    Verifica que se puede crear un usuario y el API lo devuelve (201).
    &{payload}=    Create Dictionary    firstName=Carlos    age=${30}
    ${response}=    Post On Session    api    /users/add    json=${payload}
    Should Be Equal As Integers    ${response.status_code}    201
    ${json}=    Set Variable    ${response.json()}
    Should Be Equal    ${json['firstName']}    Carlos

Regresion UI - Login Exitoso
    [Documentation]    Verifica el login exitoso en SauceDemo usando Chrome headless.
    Open Browser    ${UI_URL}    chrome    options=${CHROME_OPTS}
    Wait Until Element Is Visible    id:user-name    timeout=10s
    Input Text        id:user-name    standard_user
    Input Password    id:password     secret_sauce
    Click Button      id:login-button
    Wait Until Page Contains    Products    timeout=10s
    [Teardown]    Close Browser


*** Keywords ***
Preparar Entorno De Regresion
    [Documentation]    Se ejecuta una vez antes de todos los casos: abre la sesion HTTP.
    Create Session    api    ${API_URL}
    Log    Entorno de regresion preparado: sesion API creada.

Limpiar Entorno De Regresion
    [Documentation]    Se ejecuta una vez al final: cierra sesiones y navegadores.
    Delete All Sessions
    Close All Browsers
    Log    Entorno de regresion limpiado.
