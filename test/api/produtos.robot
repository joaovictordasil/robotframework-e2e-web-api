*** Settings ***
Resource    ../../resources/keywords/api_keywords.robot

*** Test Cases ***
Validar API De Produtos
    Criar Sessao API
    Validar Lista De Produtos