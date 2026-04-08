*** Settings ***
Library    SeleniumLibrary
Library    Collections
Resource   ../variables.robot
Resource   ../locators.robot

*** Keywords ***
Abrir Navegador
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    ${prefs}=    Create Dictionary    credentials_enable_service=${False}    profile.password_manager_enabled=${False}
    Call Method    ${options}    add_argument    --disable-notifications
    Call Method    ${options}    add_argument    --disable-popup-blocking
    Call Method    ${options}    add_argument    --incognito
    Call Method    ${options}    add_experimental_option    prefs    ${prefs}
    Open Browser    ${URL}    chrome    options=${options}
    Maximize Browser Window
    Set Selenium Timeout    10s

Fechar Navegador
    Close Browser

Realizar Login
    [Arguments]    ${user}    ${pass}
    Input Text    ${INPUT_USER}    ${user}
    Input Password    ${INPUT_PASSWORD}    ${pass}
    Click Button    ${BTN_LOGIN}

Validar Login Com Sucesso
    Wait Until Element Is Visible    ${TXT_PRODUCTS}

Validar Erro Login
    Wait Until Element Is Visible    ${ERROR_MESSAGE}
    Capture Page Screenshot

Adicionar Produto Carrinho
    Click Button    ${BTN_ADD_BACKPACK}
    Click Element    ${BTN_CART}

Validar Produto Carrinho
    Wait Until Element Is Visible    ${PRODUCT_IN_CART}

Finalizar Compra
    Wait Until Element Is Visible    ${BTN_CHECKOUT}    10s
    Click Button    ${BTN_CHECKOUT}

    Wait Until Element Is Visible    ${INPUT_FIRSTNAME}    10s
    Input Text    ${INPUT_FIRSTNAME}    Joao
    Input Text    ${INPUT_LASTNAME}    Teste
    Input Text    ${INPUT_POSTAL}    12345
    Click Button    ${BTN_CONTINUE}

    Wait Until Element Is Visible    ${TXT_OVERVIEW}    10s
    Wait Until Element Is Visible    ${BTN_FINISH}    10s
    Scroll Element Into View    ${BTN_FINISH}
    Click Element    ${BTN_FINISH}

Validar Compra Finalizada
    Wait Until Element Is Visible    ${TXT_COMPLETE_HEADER}    15s
    Element Text Should Be    ${TXT_COMPLETE_TEXT}    Thank you for your order!
    Capture Page Screenshot