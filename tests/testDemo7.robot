*** Settings ***
Documentation    test case to validate login
Library    SeleniumLibrary
Library    ../customLibraries/shop.py
Test Setup    open the browser with morgage payment url
Test Teardown    Close Browser session
Resource    ../PO/LandingPage.robot
Resource    ../PO/Generic.robot
Resource    ../PO/CartPage.robot
Resource    ../PO/CheckoutPage.robot
Resource    ../PO/PurchaseConfirmationPage.robot


*** Variables ***
@{listofProducts}    Nokia Edge    Blackberry
${country_name}    India


*** Test Cases ***
E2E purchase Validation
    LandingPage.Fill login form
    CartPage.validate card items
    Add Items To Cart And Checkouts    ${listofProducts}
    #CheckoutPage.validate checkout items    ${listofProducts}
    CheckoutPage.Perform Checkout
    PurchaseConfirmationPage.Enter The Country    ${country_name}
    PurchaseConfirmationPage.Verify Success message