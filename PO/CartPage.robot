*** Settings ***
Documentation    All the page objects and key
Library    SeleniumLibrary
Library    Collections
Resource    ../PO/Generic.robot

*** Variables ***
${shoppage_load_css}    css:.nav-link

*** Keywords ***

validate card items
    Wait until element is located on the page   ${shoppage_load_css}
    ${title_list}=    Get WebElements    css:.card-title
    @{validation_list}=    Create List    iphone X    Samsung Note 8    Nokia Edge    Blackberry
    @{actual_list}=    Create List
    FOR    ${element}    IN    @{title_list}
        Append To List    ${actual_list}    ${element.text}
    END
    Log    ${actual_list}
    Lists Should Be Equal    ${actual_list}     ${validation_list}