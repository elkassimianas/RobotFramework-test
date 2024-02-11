*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/keywords.robot
Resource   ../resources/variables.robot

*** Test Cases ***

Test Activités Section:
   # Login Devis Home
    Open Browser    ${URL}    ${Browser}    headlesschrome  --disable-gpu   --no-sandbox
    Wait Until Page Contains Element           //input[@type='email']
    Input Text    //input[@type='email']       ${CorrectEmail} 
    Input Text    //input[@type='password']    ${CorrectPassword}
    Click Button    //button[@type='submit']
    Wait Until Page Contains    Dashboard
   # CRM Section
   # Activités Section