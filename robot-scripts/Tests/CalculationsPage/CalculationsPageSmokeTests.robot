*** Settings ***
Documentation     These tests will validate the 'Calculations' page features.
Suite Setup       Insert Testing Data
Suite Teardown    Cleanup Testing Data
Test Setup        Run Keywords    Given the browser ${browser} is launched
...               AND    Given the proper URL for the page is used
Test Teardown     the browser '${browser}' is properly closed
Resource          CalculationsPageKeywords.robot
Resource          ../../Environment/CommonControls.robot

*** Variables ***
${browser}        ${EMPTY}

*** Test Cases ***
The conversion works properly on the 'Calculations' page
    [Documentation]    Using the browser '${browser}' validate the proper conversions on the 'Calculations' page.
    # Only test the navigation to the Calculations page
    GIVEN the Calculations navigation button is pressed
        WHEN the Calculations page is properly navigated to
            THEN the conversion of 0 ° C to ° F shows the 32 result
                AND the conversion of 40 ° F to ° C shows the 4.444444444444445 result
                AND the conversion of 111.11 Kg to Lbs shows the 244.99755000000002 result
                AND the conversion of 111.11 Kg to St shows the 17.49763779527559 result
                AND the conversion of 60 L to Gl shows the 15.852047556142669 result
                AND the conversion of 60 L to Pt shows the 126.78 result
                AND the conversion of 1.75 M to Ft shows the 5.741750000000001 result
                AND the conversion of 1.75 M to In shows the 68.8975 result
        WHEN the Clear All button is pressed
            THEN the inputs on the Calculations page are empty
