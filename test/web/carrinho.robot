*** Settings ***
Resource    ../../resources/keywords/web_keywords.robot
Resource    ../../resources/variables.robot

Suite Setup       Abrir Navegador
Suite Teardown    Fechar Navegador

*** Test Cases ***
Adicionar Produto Ao Carrinho
    Realizar Login    ${VALID_USER}    ${VALID_PASSWORD}
    Validar Login Com Sucesso
    Adicionar Produto Carrinho
    Validar Produto Carrinho