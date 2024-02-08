*** Variables ***
${Browser}           Chrome
${URL}               https://staging.devishome.fr/
${CorrectEmail}      tech@devishome.fr
${CorrectEmail2}     anas@flowdigitalstudio.com
${CorrectPassword}   $G3eT8XGNa3X
${ResetLink}         xpath://a[contains(@href, '/auth/forgot-password')]
${ResetButton}       xpath=//button[@type='submit']

# Side Bar elements
${CRM}                      xpath://li[@id='CRM']
${Activités}                xpath://li[@id='Activités']
${Prospection}              xpath://li[@id='Prospection']
${Aperçu}                   xpath://li[@id='Aperçu']
${Contacts & prospects}     xpath://li[@id='Contacts & prospects']
${Devis}                    xpath://li[@id='Devis']
${Comptabilité}             xpath://li[@id='Comptabilité']
${Factures}                 xpath://li[@id='Factures']
${Administration}           xpath://li[@id='Administration']
${Collaborateurs}           xpath://li[@id='Collaborateurs']
${Rôles}                    xpath://li[@id='Rôles']
${Provenances}              xpath://li[@id='Provenances']
${Prestations}              xpath://li[@id='Prestations']
${Trame rénovation}         xpath://li[@id='Trame rénovation']
${Produits}                 xpath://li[@id='Produits']

# Contacts & prospects elements
${Ajouter un prospect}      xpath=//button[contains(@class, 'MuiButton-containedPrimary') and contains(., 'Ajouter un prospect')]
${Type de Projet}           xpath=//div[contains(@class, 'MuiBox-root') and .//p[contains(text(), 'CUISINE')]]//span[contains(@class, 'MuiCheckbox-colorPrimary') and contains(@class, 'css-1jxp3dx')]
${Button Suivant}           xpath=//button[contains(@class, 'MuiButton-containedPrimary') and contains(@class, 'css-nix0ai') and contains(text(), 'Suivant')]
${Prenom du prospect}       xpath=//label[text()='Prénom']/following-sibling::div//input
${Nom du prospect}          xpath=//label[text()='Nom']/following-sibling::div//input
${Email du prospect}        xpath=//label[text()='Email']/following-sibling::div//input
${Téléphone du prospect}    xpath=//label[text()='Numéro de téléphone']/following-sibling::div//input
${Provenance}               xpath=//label[text()='Provenance']/following-sibling::div//div[@role='button']
${Description du prospect}  xpath=//label[text()='Description']/following-sibling::div//textarea
${Géolocaliser}             xpath=//button[contains(text(), 'Géolocaliser')]
${Terminer}                 xpath=//button[contains(text(), 'Terminer')]

# Activités elements
${Ajouter une activité}     xpath=//button[contains(text(), 'Ajouter une activité')]
${Destinater}               xpath=//label[text()='Destinataire']/following-sibling::div//input