*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/keywords.robot
Resource   ../resources/variables.robot
Test Teardown    Close All Browsers

*** Test Cases ***
Successful login opens the dashboard
    ${configured}=    Evaluate    all(os.environ.get(name) for name in ("TEST_URL", "TEST_EMAIL", "TEST_PASSWORD"))    modules=os
    Skip If    not ${configured}    Set TEST_URL, TEST_EMAIL and TEST_PASSWORD to run the browser test.
    Login Devis Home
    Capture Page Screenshot
