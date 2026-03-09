*** Settings ***

Library           Selenium2Library

*** Keywords ***
Login with standard user
    Open Browser    https://www.saucedemo.com/    edge
    Sleep    1s
    Input Text    id=user-name    standard_user
    Input Text    id=password    secret_sauce
    Click Button  id=login-button