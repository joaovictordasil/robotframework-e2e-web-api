*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource   ../variables.robot

*** Keywords ***
Criar Sessao API
    Create Session    fakestore    ${API_URL}

Validar Lista De Produtos
    ${response}=    GET On Session    fakestore    /products
    Status Should Be    200    ${response}
    ${json}=    Set Variable    ${response.json()}
    Length Should Be    ${json}    20