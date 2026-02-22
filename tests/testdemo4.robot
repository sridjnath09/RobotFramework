*** Settings ***
Documentation    test case to validate login
Library    SeleniumLibrary
Library    Collections
Library    String
Test Setup     open the browser with morgage payment url
Test Teardown    Close Browser session
Resource    ../PO/Generic.robot
Test Template    Validate cards display in shopping page



*** Test Cases ***        username        password
invalid username        rah        earning@830$3mK2
invalid password        rahulshetty        1234
special character         test${6}        **12!
    
    
*** Keywords ***
Validate cards display in shopping page
    [arguments]    ${username}    ${valid_password}  
    Fill Login Form    ${username}    ${valid_password}
    
    
Fill Login Form
    [arguments]    ${uname}    ${pass}
    Wait Until Element Is Visible    id:username    10s
    Input Text    id:username    ${uname}
    Input Password    id:password    ${pass}
    Click Button    signInBtn    
    
                   

      

