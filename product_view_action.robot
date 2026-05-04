*** Settings ***
Library  RequestsLibrary
Library  Collections
Resource  ../auth/bearer_auth.robot

Test Setup  Get Bearer Token

*** Test Cases ***
Return all Default Product
    [Documentation]  Test case to verify its returning all default products
    Create Session    shopper_session    ${BASE_URL}  verify=False
    ${response}=  GET On Session
    ...  shopper_session
    ...  /products/alpha
    Should Be Equal As Integers  ${response.status_code}  200
    ${body}=  Set Variable  ${response.json()}
    Log To Console    ${body}