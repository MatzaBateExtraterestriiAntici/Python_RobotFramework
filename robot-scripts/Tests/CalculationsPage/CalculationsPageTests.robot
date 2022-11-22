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
The navigation to the 'Calculations' page works as intended
    [Documentation]    Using the browser '${browser}' validate the proper navigation to the 'Calculations' page.
    # Only test the navigation to the Calculations page
    GIVEN the Calculations navigation button is pressed
    THEN the Calculations page is properly navigated to

The Celsius to Farenheit conversion works properly on the 'Calculations' page
    [Documentation]    Using the browser '${browser}' validate the proper Celsius to Farenheit conversion on the 'Calculations' page.
    # Only test the navigation to the Calculations page
    GIVEN the Calculations navigation button is pressed
    WHEN the Calculations page is properly navigated to
    THEN the conversion of 10 ° C to ° F shows the 50 result
        AND the conversion of 3 ° C to ° F shows the 37.4 result
        AND the conversion of 0 ° C to ° F shows the 32 result
        AND the conversion of 37 ° C to ° F shows the 98.6 result
        AND the conversion of 41 ° C to ° F shows the 105.8 result

The Farenheit to Celsius conversion works properly on the 'Calculations' page
    [Documentation]    Using the browser '${browser}' validate the proper Farenheit to Celsius conversion on the 'Calculations' page.
    # Only test the navigation to the Calculations page
    GIVEN the Calculations navigation button is pressed
    WHEN the Calculations page is properly navigated to
    THEN the conversion of 0 ° F to ° C shows the -17.77777777777778 result
        AND the conversion of 20 ° F to ° C shows the -6.666666666666667 result
        AND the conversion of 40 ° F to ° C shows the 4.444444444444445 result
        AND the conversion of 99 ° F to ° C shows the 37.22222222222222 result
        AND the conversion of 105.8 ° F to ° C shows the 41 result

The Kilograms to Pounds conversion works properly on the 'Calculations' page
    [Documentation]    Using the browser '${browser}' validate the proper Kilograms to Pounds conversion on the 'Calculations' page.
    # Only test the navigation to the Calculations page
    GIVEN the Calculations navigation button is pressed
    WHEN the Calculations page is properly navigated to
    THEN the conversion of 1 Kg to Lbs shows the 2.205 result
        AND the conversion of 90 Kg to Lbs shows the 198.45000000000002 result
        AND the conversion of 111.11 Kg to Lbs shows the 244.99755000000002 result
        AND the conversion of 2000 Kg to Lbs shows the 4410 result
        AND the conversion of -2000 Kg to Lbs shows the -4410 result

The Kilograms to Stones conversion works properly on the 'Calculations' page
    [Documentation]    Using the browser '${browser}' validate the proper Kilograms to Stones conversion on the 'Calculations' page.
    # Only test the navigation to the Calculations page
    GIVEN the Calculations navigation button is pressed
    WHEN the Calculations page is properly navigated to
    THEN the conversion of 1 Kg to St shows the 0.15748031496062992 result
        AND the conversion of 90 Kg to St shows the 14.173228346456694 result
        AND the conversion of 111.11 Kg to St shows the 17.49763779527559 result
        AND the conversion of 2000 Kg to St shows the 314.96062992125985 result
        AND the conversion of -2000 Kg to St shows the -314.96062992125985 result

The Liters to Gallons conversion works properly on the 'Calculations' page
    [Documentation]    Using the browser '${browser}' validate the proper Liters to Gallons conversion on the 'Calculations' page.
    # Only test the navigation to the Calculations page
    GIVEN the Calculations navigation button is pressed
    WHEN the Calculations page is properly navigated to
    THEN the conversion of 1 L to Gl shows the 0.2642007926023778 result
        AND the conversion of 15.9 L to Gl shows the 4.200792602377807 result
        AND the conversion of 60 L to Gl shows the 15.852047556142669 result
        AND the conversion of 111.11 L to Gl shows the 29.355350066050196 result
        AND the conversion of -123 L to Gl shows the -32.49669749009247 result

The Liters to Pints conversion works properly on the 'Calculations' page
    [Documentation]    Using the browser '${browser}' validate the proper Liters to Pints conversion on the 'Calculations' page.
    # Only test the navigation to the Calculations page
    GIVEN the Calculations navigation button is pressed
    WHEN the Calculations page is properly navigated to
    THEN the conversion of 1 L to Pt shows the 2.113 result
        AND the conversion of 21.87 L to Pt shows the 46.211310000000005 result
        AND the conversion of 60 L to Pt shows the 126.78 result
        AND the conversion of 111.11 L to Pt shows the 234.77543 result
        AND the conversion of -123 L to Pt shows the -259.899 result

The Meters to Feet conversion works properly on the 'Calculations' page
    [Documentation]    Using the browser '${browser}' validate the proper Meters to Feet conversion on the 'Calculations' page.
    # Only test the navigation to the Calculations page
    GIVEN the Calculations navigation button is pressed
    WHEN the Calculations page is properly navigated to
    THEN the conversion of 1.75 M to Ft shows the 5.741750000000001 result
        AND the conversion of 50 M to Ft shows the 164.05 result
        AND the conversion of 200 M to Ft shows the 656.2 result
        AND the conversion of 455.55 M to Ft shows the 1494.65955 result
        AND the conversion of -123.4 M to Ft shows the -404.8754 result

The Meters to Inches conversion works properly on the 'Calculations' page
    [Documentation]    Using the browser '${browser}' validate the proper Meters to Inches conversion on the 'Calculations' page.
    # Only test the navigation to the Calculations page
    GIVEN the Calculations navigation button is pressed
    WHEN the Calculations page is properly navigated to
    THEN the conversion of 1.75 M to In shows the 68.8975 result
        AND the conversion of 21.87 M to In shows the 861.0219 result
        AND the conversion of 60 M to In shows the 2362.2 result
        AND the conversion of 111.11 M to In shows the 4374.4007 result
        AND the conversion of -123.4 M to In shows the -4858.258 result