*** Settings ***
Documentation    A resourcefile with resualable keyword and varioble
Library    SeleniumLibrary


*** Variables ***
${username}    rahulshettyacademy
${invalid_password}    12345
${valid_password}    Learning@830$3mK2
${url}    https://rahulshettyacademy.com/loginpagePractise/

*** Keywords ***
open the browser with morgage payment url
    #Create Webdriver    Chrome
    #Go To  ${url}
    Open Browser    ${url}    chrome


Close Browser session
    Close Browser
    
    
Wait until element is located on the page
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}    10