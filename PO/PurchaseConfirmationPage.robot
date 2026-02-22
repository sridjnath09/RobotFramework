*** Settings ***
Documentation    All the page objects and key
Library    SeleniumLibrary
Resource    Generic.robot

*** Variables ***

*** Keywords ***
Enter the Country
    [Arguments]    ${country_name}    
    Input Text    id:country    ${country_name}
    Generic.Wait Until Element Is Located On The Page  //a[text()='${country_name}']
    Click Element    //a[text()='${country_name}']
    Click Element    css:.checkbox label
    Click Element    css:.btn-success

Verify Success message
     Page Should Contain       Success!