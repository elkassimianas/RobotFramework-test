*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/keywords.robot
Resource   ../resources/variables.robot


*** Test Cases ***

Test Activités Section:
   Open Browser    https://robotframework.org/    headlesschrome
    Sleep    5 seconds
    Capture Page Screenshot
    Close Browser