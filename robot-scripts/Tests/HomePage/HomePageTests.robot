*** Settings ***
Documentation     These tests will validate the 'Home' page features.
Suite Setup       Insert Testing Data
Suite Teardown    Cleanup Testing Data
Test Setup        Run Keywords    Given the browser ${browser} is launched
...               AND    Given the proper URL for the page is used
Test Teardown     the browser '${browser}' is properly closed
Resource          HomePageKeywords.robot
Resource          ../../Environment/CommonControls.robot

*** Variables ***
${browser}        ${EMPTY}

*** Test Cases ***
The navigation to the 'Home' page works as intended
    [Documentation]    The home page is properly navigated to (using the browser '${browser}')
    # Only test the navigation to the 'Home' page
    WHEN the Home navigation button is pressed
    THEN the Home page is properly navigated to