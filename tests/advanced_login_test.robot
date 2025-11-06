*** Settings ***
Library    SeleniumLibrary
Library    ../keywords/MyKeywords.py

*** Variables ***
${URL}     https://ecommerce-playground.lambdatest.io/index.php?route=account/login
${BROWSER}     Chrome
${USERNAME}    %{TEST_USERNAME}
${PASSWORD}    %{TEST_PASSWORD}


*** Test Cases ***
Valid Login Should Succeed
    Open Browser    ${URL}  ${BROWSER}
    Maximize Browser Window
    Login With Credentials    ${USERNAME}    ${PASSWORD}
    Sleep    2s
    Page Should Contain    My Account
    Close Browser