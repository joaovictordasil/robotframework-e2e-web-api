*** Settings ***
Resource    ../../resources/keywords/web_keywords.robot
Resource    ../../resources/variables.robot

Suite Setup       Abrir Navegador
Suite Teardown    Fechar Navegador

*** Test Cases ***
Login Com Sucesso
    Realizar Login    ${VALID_USER}    ${VALID_PASSWORD}
    Validar Login Com Sucesso

Login Invalido
    Go To    ${URL}
    Realizar Login    ${INVALID_USER}    ${INVALID_PASSWORD}
    Validar Erro Login