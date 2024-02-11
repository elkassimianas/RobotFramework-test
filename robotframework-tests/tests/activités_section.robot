*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/keywords.robot
Resource   ../resources/variables.robot

Suite Teardown    Close All Browsers

*** Test Cases ***

Test Activités Section:
   # Login Devis Home
    ${chrome_options} =     Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method    ${chrome_options}   add_argument    headless
    Call Method    ${chrome_options}   add_argument    disable-gpu
    ${options}=     Call Method     ${chrome_options}    to_capabilities     

    Open Browser    ${URL}    browser=chrome    remote_url=http://localhost:4444/wd/hub     desired_capabilities=${options}

    # Open Browser    ${URL}    ${Browser}    headlesschrome  --disable-gpu   --no-sandbox
    Wait Until Page Contains Element           //input[@type='email']
    Input Text    //input[@type='email']       ${CorrectEmail} 
    Input Text    //input[@type='password']    ${CorrectPassword}
    Click Button    //button[@type='submit']
    Wait Until Page Contains    Dashboard
   # CRM Section
   # Activités Section