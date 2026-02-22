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
    Get book details
    Delete the Book
    
    
*** Keywords ***
Validate Dictionary
    [Tags]    API
    &{diction}=    Create Dictionary    name=rahulshetty    course=python    website=rahulshettyacademy.com
    Dictionary Should Contain Key    ${diction}    name
    Log    ${diction}[name]
    ${url}=    Get From Dictionary    ${diction}    website

Add books into library
    [Tags]    API
    &{req_body}=    Create Dictionary    name=RobotFramework    isbn=697492    aisle=98708    author=deepNath
    ${response}=    POST    ${baseURL}/Library/Addbook.php    json=${req_body}
    Log    ${response}
    Log    ${response.json()}
    ${book_id}=    Get From Dictionary    ${response.json()}    ID
    Set Global Variable    ${book_id}
    #log ${book_id}
    Should Be Equal As Strings    successfully added    ${response.json()}[Msg]
    Status Should Be    200    ${response}

Get book details
    [Tags]    API
    ${get_response}=    GET    ${baseURL}/Library/GetBook.php    params=ID=${book_id}
    log    ${get_response.json()}


Delete the book
    [Tags]    API
    ${bookID_dict}=    Create Dictionary    ID=${book_id}
    ${delete_response}=    POST    ${baseURL}/Library/DeleteBook.php    json=${bookID_dict}
    log     ${delete_response}
    Should Be Equal As Strings    book is successfully deleted    ${delete_response.json()}[msg]