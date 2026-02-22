*** Settings ***
Documentation    All the page objects and key
Library    SeleniumLibrary

*** Variables ***


*** Keywords ***
validate checkout items
    [Arguments]    ${productList}
    @{checkoutItemList}=    Get Webelements    //h4[@class='media-heading']/a
    Log    ${productList}
    Log    ${checkoutItemList}
    Lists Should Be Equal     ${productList}    ${checkoutItemList}

Perform Checkout
    Click Button    CSS:.btn-success