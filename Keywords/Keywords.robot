*** Settings ***
Library     SeleniumLibrary
Resource    ../Variables/Variables.robot

*** Keywords ***
Abrir Tienda Demoblaze
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

Agregar Producto Al Carrito
    Wait Until Page Contains Element    css=a[href='prod.html?idp_=6']
    Click Element                       css=a[href='prod.html?idp_=6']
    Wait Until Page Contains            ${PRODUCT_NAME}
    Page Should Contain                 ${PRODUCT_NAME}
    Click Element                       xpath=//a[@class='btn btn-success btn-lg']
    Sleep                               1s    # Pequeña pausa para asegurar que el alert aparezca en pantalla
    Handle Alert                        accept

Verificar Carrito De Compras
    Click Element                       css=#cartur
    Wait Until Page Contains            ${PRODUCT_NAME}
    Page Should Contain                 ${PRODUCT_NAME}

Completar Proceso De Checkout
    Click Element                       xpath=//button[@class='btn btn-success']
    Wait Until Element Is Visible       xpath=//h5[text()='Place order']
    Input Text                          id=name       ${USER_NAME}
    Input Text                          id=country    ${USER_COUNTRY}
    Input Text                          id=city       ${USER_CITY}
    Input Text                          id=card       ${USER_CARD}
    Input Text                          id=month      ${USER_MONTH}
    Input Text                          id=year       ${USER_YEAR}
    Click Element                       xpath=//button[text()='Purchase']
    Wait Until Page Contains            Thank you for your purchase
    Click Element                       xpath=//button[text()='OK']