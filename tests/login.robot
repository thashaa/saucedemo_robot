*** Settings ***
Library    SeleniumLibrary
Resource    ../resources/keywords.robot

*** Test Cases ***
Login Success
    Open Login Page 
    Login as Standard User 
    Verify Login Success
    Close Browser