*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/keywords.robot
Resource   ../resources/variables.robot


*** Test Cases ***

Test Activités Section:
   Login Devis Home
   Capture Page Screenshot
   Close Browser