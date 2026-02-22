*** Settings ***
Documentation    test case to validate login
Library    SeleniumLibrary
Library    Collections
Library    String
Test Setup     open the browser with morgage payment url
Test Teardown    Close Browser session
Resource    ../PO/Generic.robot




*** Test Cases ***
Validate child window functionality
    Select the link for child window
    Verify the user is switched to child window
    Grab the emailID from the child window
    switch to parent window and enter the email


*** Keywords ***
Select the link for child window
    Click Element    css:.blinkingText
    Sleep    5

Verify the user is switched to child window 
    Switch Window    NEW
    Title Should Be    RS Academy

Grab the emailID from the child window
    ${string}=    Get Text    css:.red
    @{string_list_t}=    Split String    ${string}
    ${emailID}=    Get From List    ${string_list_t}    4
    Set Global Variable   ${emailID}

switch to parent window and enter the email
    Switch Window    MAIN
    Input Text    id:username    ${emailID}   
    Sleep    5
