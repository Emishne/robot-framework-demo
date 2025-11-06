*** Settings ***
Library          SeleniumLibrary

*** Variables ***
${URL}           https://ecommerce-playground.lambdatest.io/index.php?route=account/login
${BROWSER}       Chrome
# Credentials are loaded from environment variables (set via .env file)
# %{VARIABLE} syntax reads from environment variables
${USERNAME}      %{TEST_USERNAME}
${PASSWORD}      %{TEST_PASSWORD}

*** Test Cases ***
Valid Login Should Succeed
    Open Browser To Login Page
    Input Login Credentials
    Submit Login Form
    Verify Successful Login
    [Teardown]    Close Browser

*** Keywords ***
Open Browser To Login Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Title Should Be    Account Login

Input Login Credentials
    Wait Until Element Is Visible    name:email    timeout=10s
    Input Text    name:email    ${USERNAME}
    Input Password    name:password    ${PASSWORD}

Submit Login Form
    Click Element    xpath://input[@value='Login']
    Sleep    2s

Verify Successful Login
    Wait Until Page Contains    My Account    timeout=10s
    Page Should Contain    My Account
    Location Should Contain    route=account/account