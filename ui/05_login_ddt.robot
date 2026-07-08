*** Settings ***
Library    SeleniumLibrary
Suite Setup    Open Browser    https://www.saucedemo.com    chrome
Suite Teardown    Close Browser
Test Template    Validar Intento De Login

*** Test Cases ***
Usuario estandar    standard_user    secret_sauce    exito
Usuario bloqueado   locked_out_user  secret_sauce    error
Clave incorrecta    standard_user    clave_invalida  error
Usuario vacio    ${EMPTY}    secret_sauce    error

Agregar Producto Al Carrito
    [Template]    NONE
    Login Exitoso Estandar
    Agregar Producto Al Carrito    id:add-to-cart-sauce-labs-backpack
    Verificar Cantidad En Carrito    1

*** Keywords ***
Ingresar Credenciales
    [Arguments]    ${usuario}    ${clave}
    Input Text    id:user-name    ${usuario}
    Input Text    id:password    ${clave}
    Click Button    id:login-button

Validar Intento De Login
    [Arguments]    ${usuario}    ${clave}    ${resultado}
    Go To    https://www.saucedemo.com
    Ingresar Credenciales    ${usuario}    ${clave}
    Run Keyword If    '${resultado}' == 'exito'
    ...    Wait Until Page Contains    Products
    ...    ELSE
    ...    Element Should Be Visible    css:h3[data-test='error']

Login Exitoso Estandar
    Go To    https://www.saucedemo.com
    Ingresar Credenciales    standard_user    secret_sauce
    Wait Until Page Contains    Products

Agregar Producto Al Carrito
    [Arguments]    ${boton_producto}
    Click Element    ${boton_producto}

Verificar Cantidad En Carrito
    [Arguments]    ${cantidad_esperada}
    Wait Until Element Is Visible    css:.shopping_cart_badge    timeout=5s
    Element Text Should Be    css:.shopping_cart_badge    ${cantidad_esperada}