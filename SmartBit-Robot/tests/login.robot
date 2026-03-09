*** Settings ***
Documentation       Cenário de teste para realizar login e validações de campo obrigatorios

Library         Browser


*** Test Cases ***
Efetuar login com usuario valido
    New Browser     browser=chromium        headless=False
    New Page        http://localhost:3000

    Fill Text       id=name         Renan Felipe
    Fill Text       id=email        renan@gmail.com
    Fill Text       id=document     43762869073

    Click           css=button >> text=Cadastrar

    Sleep        10s