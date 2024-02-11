*** Settings ***
Library    SeleniumLibrary
Library    Screenshot
Resource    variables.robot

*** Keywords ***

Start Browser Headless
    ${chrome_options} =    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys
    Call Method    ${chrome_options}    add_argument    --headless
    Call Method    ${chrome_options}    add_argument    --no-sandbox
    Call Method    ${chrome_options}    add_argument    --disable-dev-shm-usage
    Create WebDriver    Chrome    chrome_options=${chrome_options}
    Go To    ${URL}

Login Devis Home
    ${is_headless} =    Set Variable If    ${{ True if "${BROWSER}" == "headlesschrome" else False }}    ${True}    ${False}
    Run Keyword If    ${is_headless}    Start Browser Headless  ${URL}

    #Open Browser    ${URL}    ${Browser}    headlesschrome
    Wait Until Page Contains Element           //input[@type='email']
    Input Text    //input[@type='email']       ${CorrectEmail} 
    Input Text    //input[@type='password']    ${CorrectPassword}
    Click Button    //button[@type='submit']
    Wait Until Page Contains    Dashboard

# ****************************************
# ******** SIDE BAR SECTIONS ***********
# ****************************************

CRM Section
    Wait Until Page Contains Element    ${CRM}
    Click Element    ${CRM}
    Wait Until Page Contains Element    ${Activités}
    BuiltIn.Sleep    1s


Prospection Section
    Wait Until Page Contains Element    ${Prospection}
    Click Element    ${Prospection}
    Wait Until Page Contains Element    ${Contacts & prospects}
    BuiltIn.Sleep    1s

Aperçu Section
    Prospection Section
    Click Element    ${Aperçu}
    Wait Until Page Contains            Prospection preview
    BuiltIn.Sleep    1s

Contacts & prospects Section
    Prospection Section
    Wait Until Page Contains Element    ${Contacts & prospects}
    Click Element                       ${Contacts & prospects}
    Wait Until Page Contains            Contacts & prospects
    Input Text    id=table-search-input    ABDEL HAMLAT
    BuiltIn.Sleep    5s
    # Click on the element once it is visible
    ${elements}=    Execute JavaScript    return [...document.querySelectorAll('a')].find(el => el.textContent.includes('ABDEL HAMLAT'));
    Click Element    ${elements}
    # Add other actions or verifications as needed
    Wait Until Page Contains    Détails
    BuiltIn.Sleep    2s
    Go Back
    BuiltIn.Sleep    2s
    Go Back
    Wait Until Element Is Visible    xpath=//div[@aria-label='Prospect']
    BuiltIn.Sleep    10s
    Click Element                       ${Ajouter un prospect}
    Wait Until Page Contains            Création d'un prospect
    BuiltIn.Sleep    18s
    Click Element                       ${Type de Projet}
    Wait Until Page Contains Element    ${Button Suivant}
    Click Element                       ${Button Suivant}
    BuiltIn.Sleep    1s
    ######## Fill Prénom ########
    Wait Until Element Is Visible       ${Prenom du prospect}
    Input Text                          ${Prenom du prospect}    AnasTest
    ######## Fill Nom ########
    # Wait until the field is visible
    Wait Until Element Is Visible       ${Nom du prospect}
    Input Text                          ${Nom du prospect}    ElKassimiTest11
    ####### Fill Email #######
    # Wait until the field is visible
    Wait Until Element Is Visible       ${Email du prospect}
    Input Text                          ${Email du prospect}    anas@flowdigitalTest.com
    ####### Fill Téléphone #######
    # Wait until the field is visible
    Wait Until Element Is Visible       ${Téléphone du prospect}
    Input Text                          ${Téléphone du prospect}    +33633561562
    ####### Fill Provenance #######
    # Open the dropdown by clicking on the field
    Click Element                       ${Provenance}
    # Select the first option
    Execute JavaScript    document.querySelector("ul[role='listbox'] li[data-value='1']").click()
    ###### Fill Description #######
    Input Text                          ${Description du prospect}    Automation Test
    ###### Button Suivant #######
    Wait Until Page Contains Element    ${Button Suivant}
    Click Element                       ${Button Suivant}
    BuiltIn.Sleep    1s
    ###### Button GéoLocaliser #######
    Click Element                       ${Géolocaliser}
    ###### Button Suivant #######
    BuiltIn.Sleep    2s
    Wait Until Page Contains Element    ${Button Suivant}
    Click Element                       ${Button Suivant}
    BuiltIn.Sleep    1s
    ###### Button Suivant #######
    Wait Until Page Contains Element    ${Terminer}
    Click Element                       ${Terminer}
    BuiltIn.Sleep    2s
    Wait Until Page Contains            Contacts & prospects
    BuiltIn.Sleep    1s

Activités Section
    Click Element                       ${Activités}
    Wait Until Page Contains            Activités
    BuiltIn.Sleep    1s
    Click Element                       ${Ajouter une activité}
    BuiltIn.Sleep    1s
    Wait Until Page Contains            Création d'une activité
    Wait Until Element Is Visible    xpath=//label[text()='Destinataire']
    BuiltIn.Sleep    2s
    Input Text                        ${Destinater}   ElKassimiTest11
    Wait Until Element Is Visible    xpath=//li[@role='option' and contains(text(), 'ElKassimiTest11')]
    Click Element    xpath=//li[@role='option' and contains(text(), 'ElKassimiTest11')]
    BuiltIn.Sleep    1s
    Click Element    xpath=//button[contains(text(), 'Valider')]
    Wait Until Page Contains            Activités
    BuiltIn.Sleep    2s



Devis Section
    Wait Until Page Contains Element    ${Devis}
    Scroll Element Into View            ${Devis}
    Wait Until Element Is Visible       ${Devis}
    Click Element                       ${Devis}
    Wait Until Page Contains            Devis
    BuiltIn.Sleep    3s
    ${element_locator}    Set Variable    xpath=//div[contains(@class, 'MuiDataGrid-cell--withRenderer')][1]
    # Wait for the element to be clickable
    Wait Until Element Is Visible    ${element_locator}
    Wait Until Element Is Enabled    ${element_locator}
    Click Element    ${element_locator}
    BuiltIn.Sleep    3s
    Wait Until Page Contains            Détails du devis
    BuiltIn.Sleep    3s

Comptabilité Section
    Wait Until Page Contains Element    ${Comptabilité}
    Click Element                       ${Comptabilité}
    Wait Until Page Contains Element    ${Factures}
    BuiltIn.Sleep    1s

Factures Section
    Wait Until Page Contains Element    ${Factures}
    Click Element                       ${Factures}
    Wait Until Page Contains            Factures
    BuiltIn.Sleep    1s

Administration Section
    Wait Until Page Contains Element    ${Administration}
    Click Element                       ${Administration}
    Wait Until Page Contains Element    ${Collaborateurs}
    BuiltIn.Sleep    1s

Collaborateurs Section
    Wait Until Page Contains Element    ${Collaborateurs}
    Click Element                       ${Collaborateurs}
    Wait Until Page Contains            Collaborateurs
    BuiltIn.Sleep    2s
    ${element_locator}    Set Variable    xpath=//div[contains(@class, 'MuiDataGrid-cell--withRenderer')][1]
    # Wait for the element to be clickable
    Wait Until Element Is Visible    ${element_locator}
    Wait Until Element Is Enabled    ${element_locator}
    # Click the first element
    Click Element    ${element_locator}
    Wait Until Page Contains        Collaborateur (admin)
    BuiltIn.Sleep    2s
    Go back
    BuiltIn.Sleep    2s
    Wait Until Element Is Visible    xpath=//div[@aria-label='Collaborateur']

Rôles Section
    Wait Until Page Contains Element    ${Rôles}
    Click Element                       ${Rôles}
    Wait Until Page Contains            Rôles
    BuiltIn.Sleep    1s

Provenances Section
    Wait Until Page Contains Element    ${Provenances}
    Click Element                       ${Provenances}
    Wait Until Page Contains            Provenances
    BuiltIn.Sleep    1s

Prestations Section
    Wait Until Page Contains Element    ${Prestations}
    Click Element                       ${Prestations}
    Wait Until Page Contains            Prestations
    BuiltIn.Sleep    1s

Trame rénovation Section
    Wait Until Page Contains Element    ${Trame rénovation}
    Click Element                       ${Trame rénovation}
    Wait Until Page Contains            Trame rénovation
    BuiltIn.Sleep    1s

Produits Section
    Wait Until Page Contains Element    ${Produits}
    Click Element                       ${Produits}
    Wait Until Page Contains            Produits
    BuiltIn.Sleep    1s