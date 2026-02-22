*** Settings ***
Documentation    test case to validate login
Library    SeleniumLibrary
Library    ../customLibraries/shop.py
Test Teardown    Close Browser
Resource    ../PO/LandingPage.robot


*** Variables ***
${Error_message_login}    Incorrect  username/password.
@{listofProducts}    Blackberry    Nokia Edge

*** Variables ***
Validate successful login
    open the browser with morgage payment url
    LandingPage.Fill login form


*** Keywords ***
open the browser with morgage payment url
    Create Webdriver    Chrome
    Go To    https://rahulshettyacademy.com/loginpagePractise/
    Hello World



Fill login form
    Input Text    id:username    rahulshettyacademy
    Input Password    id:password    Learning@830$3mK2
    Click Button    signInBtn
    sleep    5
    Add Items To Cart And Checkouts    ${listofProducts}
    Sleep    5

