# https://robocorp.com/docs/languages-and-frameworks/robot-framework/cheat-sheet
*** Settings ***
Library           SeleniumLibrary
Library           String
Library           Process
Library           Collections
Library           ../Navigation/NavigationRepository.py     WITH NAME     NR
Library           HomePageRepository.py     WITH NAME     HPR

*** Keywords ***
the ${page} navigation button is pressed
    Log To Console    Go to the page '${page}'
    ${homeButtonID}     NR.Return the needed element repository value     Navigation Menu Home button     ID
    Element Should Be Enabled    id:${homeButtonID}
    Click Element    id:${homeButtonID}

the ${page} page is properly navigated to
    Log To Console    Go to the page '${page}'
    ${homeButtonID}     NR.Return the needed element repository value     Navigation Menu Home button     ID
    ${googleButton}     HPR.Return the needed element repository value     GoToGoogle button     ID
    Element Should Be Enabled     id:${homeButtonID}
    Wait Until Element Is Enabled     id:${googleButton}
    Wait Until Element Is Visible     id:${googleButton}