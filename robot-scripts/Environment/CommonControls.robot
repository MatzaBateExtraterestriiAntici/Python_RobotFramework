*** Settings ***
Library           SeleniumLibrary
Library           String
Library           DateTime
Library           Process
Library           Constants.py

*** Variables ***
${browser}        ${EMPTY}

*** Keywords ***
Insert Testing Data
    Log    DateTime.Get Current Date
    # TO ADD ---> test data creation ...

Cleanup Testing Data
    Log    Get Current Date
    # TO ADD ---> clean-up activities ....

Open Opera browser
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys
    ${operaExe}=     getOperaLocation
    ${options.binary_location} =    Set Variable     ${operaExe}
    Create Webdriver    Opera    options=${options}

Open other browser
    Open Browser    about:blank    ${browser}

the browser ${browser} is launched
    #Run Keyword If    "${browser}"=="opera"    Open Opera browser
    #Run Keyword Unless    "${browser}"=="opera"
    Open other browser
    Sleep    3

the proper URL for the page is used
    Set Selenium Implicit Wait    10
    Set Window Size   1500   850
    Set Selenium Timeout    5
    ${baseURL}=     getBaseURL
    Go To    ${baseURL}
    Wait Until Element Is Visible    xpath=//picture[@class='header-img']

terminate Opera process
    Terminate Process    launcher.exe

the browser '${browser}' is properly closed
    Run Keyword If    "${browser}"=="opera"    terminate Opera process
    Run Keyword Unless    "${browser}"=="opera"    Close Browser
    Sleep    3
