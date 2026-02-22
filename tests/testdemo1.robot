*** Settings ***
Documentation    test case to validate login
Library    SeleniumLibrary
Test Teardown    Close Browser

*** Variables ***
${Error_message_login}    Incorrect  username/password.

*** Test Cases ***
Validate successful login
    open the browser with morgage payment url
    Fill login form
    wait until it displays error message
    verify error message


*** Keywords ***
open the browser with morgage payment url
    Create Webdriver    Chrome
    Go To    https://rahulshettyacademy.com/loginpagePractise/


Fill login form
    Input Text    id:username    ABCD
    Input Password    id:password    12345
    Click Button    signInBtn


wait until it displays error message
    Wait Until Element Is Visible    css:.alert-danger

verify error message
    ${error_message}=    Get Text    css:.alert-danger
    Should Be Equal    ${error_message}    ${Error_message_login}
    Element Text Should Be    css:.alert-danger     ${Error_message_login}