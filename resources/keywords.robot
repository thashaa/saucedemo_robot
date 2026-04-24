*** Settings ***
Library    SeleniumLibrary

*** Keywords ***
Open Login Page
    Open Browser    https://www.saucedemo.com/    chrome
    Maximize Browser Window

Login As Standard User
    Input Text    css=[data-test="username"]    standard_user
    Input Text    css=[data-test="password"]    secret_sauce
    Click Button  css=[data-test="login-button"]

Verify Login Success 
    Location Should Be  https://www.saucedemo.com/inventory.html
    Element Should Be Visible    css=div.app_logo