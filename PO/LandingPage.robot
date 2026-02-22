*** Settings ***
Documentation    All the page objects and key
Library    SeleniumLibrary

*** Variables ***
${username}    rahulshettyacademy
${invalid_password}    12345
${valid_password}    Learning@830$3mK2
${url}    https://rahulshettyacademy.com/loginpagePractise/

*** Keywords ***


Fill login form
    Wait Until Element Is Visible    username
    Input Text    id:username    rahulshettyacademy
    Input Password    id:password    Learning@830$3mK2
    Click Button    signInBtn
