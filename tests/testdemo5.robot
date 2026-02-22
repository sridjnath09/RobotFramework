*** Settings ***
Documentation    test case to validate login
Library    SeleniumLibrary
Library    Collections
Library    String
Library    DataDriver    file=resources/data.csv    encoding=utf_8    dialect=unix
Test Setup     open the browser with morgage payment url
Test Teardown    Close Browser session
Resource    ../PO/Generic.robot
Test Template    Fill Login Form



*** Test Cases ***        username        password
Login with user ${username} and password ${password}    xyz    1234
    
    
*** Keywords ***
    
    
Fill Login Form
    [arguments]    ${uname}    ${pass}
    Wait Until Element Is Visible    id:username    10s
    Input Text    id:username    ${uname}
    Input Password    id:password    ${pass}
    Click Button    signInBtn    
    
                   

      

