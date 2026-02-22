*** Settings ***
Documentation    test case to validate login
Library    SeleniumLibrary
Library    Collections
Test Setup     open the browser with morgage payment url
Test Teardown    Close Browser session
Resource    ../PO/Generic.robot

*** Variables ***
${Error_message_login}    Incorrect  username/password.
${shoppage_load_css}    css:.nav-link
${invalid_error_css}    css:.alert-danger

*** Test Cases ***
#Validate unsuccessful login
#    Fill login form    ${username}    ${invalid_password}
#    wait until it displays error message
 #   verify error message

Validate cards display in shopping page
    Fill Login Form    ${username}    ${valid_password}
    wait Until Element Is located in the page   ${shoppage_load_css}
    validate card items
    Select the cart    Blackberry

Select the form and navigate to child window
    Fill the login details and select the user option

    
*** Keywords ***
Fill login form
    [arguments]    ${uname}    ${pass}
    Input Text    id:username    ${uname}
    Input Password    id:password    ${pass}
    Click Button    signInBtn

wait Until Element Is located in the page
    [arguments]    ${element}
    Wait Until Element Is Visible    ${element}

wait until it displays error message
    Wait Until Element Is Visible    ${invalid_error_css} 

verify error message
    ${error_message}=    Get Text    ${invalid_error_css} 
    Should Be Equal    ${error_message}    ${Error_message_login}
    Element Text Should Be    ${invalid_error_css}    ${Error_message_login}
    
validate card items
    ${title_list}=    Get WebElements    css:.card-title
    @{validation_list}=    Create List    iphone X    Samsung Note 8    Nokia Edge    Blackberry
    @{actual_list}=    Create List
    FOR    ${element}    IN    @{title_list}
        Append To List    ${actual_list}    ${element.text}
    END
    Lists Should Be Equal    ${actual_list}     ${validation_list}
    
Select the cart
     [arguments]    ${cardName}
     ${cardTitleList}=    Get Webelements    css:.card-title
     ${index}=    Set Variable    1
     FOR    ${element}    IN     @{cardTitleList}
         Exit For Loop If	 '${element.text}' == '${cardName}'
         ${index} =    Evaluate    ${index} + 1
     END
     Click Button    xpath:(//*[@class='card-footer'])[${index}]/button
     Sleep    30s

Fill the login details and select the user option
    Input Text    id:username    rahulshettyacademy
    Input Password    id:password    learning@830$3mK2
    Click Element    css:input[value=user]
    Wait Until Element Is Visible    css:.modal-body
    Click Button    id:okayBtn
    Click Button    id:okayBtn
    Select From List By Value    css:select.form-control    stud
    Select Checkbox    id:terms
    Checkbox Should Be Selected    id:terms
    Click Button    id:signInBtn