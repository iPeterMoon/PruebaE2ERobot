*** Settings ***
Resource    ../Keywords/Keywords.robot
Test Teardown   Close Browser  # Se asegura de cerrar el navegador al final, pase o falle la prueba.

*** Test Cases ***
TC_001 E2E Compra
    [Documentation]    Prueba de extremo a extremo para la compra de un Sony Xperia z5.
    Abrir Tienda Demoblaze
    Agregar Producto Al Carrito
    Verificar Carrito De Compras
    Completar Proceso De Checkout