*** Settings ***
Documentation    Create Dictionary and validate
Library    Collections
Library    RequestsLibrary


*** Variables ***
${baseURL}    https://rahulshettyacademy.com

*** Test Cases ***
Create Dictionary
    Validate Dictionary
    Add books into library
    
    
*** Keywords ***
Validate Dictionary
    &{diction}=    Create Dictionary    name=rahulshetty    course=python    website=rahulshettyacademy.com
    Dictionary Should Contain Key    ${diction}    name
    Log    ${diction}[name]
    ${url}=    Get From Dictionary    ${diction}    website

Add books into library
    &{req_body}=    Create Dictionary    name=RobotFramework    isbn=65789    aisle=98708    author=deepNath
    POST    ${baseURL}/Library/Addbook.php    json=${req_body}    expected_status=200