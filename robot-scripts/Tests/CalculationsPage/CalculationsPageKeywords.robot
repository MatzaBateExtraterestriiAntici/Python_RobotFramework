*** Settings ***
Library           SeleniumLibrary
Library           String
Library           Process
Library           Collections
Resource          ../../Environment/CustomElementMethods.robot
Library           ../Navigation/NavigationRepository.py     WITH NAME     NR
Library           CalculationsPageRepository.py     WITH NAME     CPR

*** Keywords ***
the ${page} navigation button is pressed
    Log To Console    \n
    ${calculationsPageButtonID}     NR.Return the needed element repository value     Navigation Menu Calculations button     ID
    Element Should Be Enabled   id:${calculationsPageButtonID}
    Click Element    id:${calculationsPageButtonID}
    Log To Console    Click the button to navigate to the page '${page}'

the ${page} page is properly navigated to
    Log To Console    Go to the page '${page}'
    ${inputC°ID}     CPR.Return the needed element repository value     InputBox Degrees Celsius     ID
    ${inputF°ID}     CPR.Return the needed element repository value     InputBox Degrees Farenheit     ID
    ${inputKgLbsID}     CPR.Return the needed element repository value     InputBox Kilograms to Pounds     ID
    ${inputKgStID}     CPR.Return the needed element repository value     InputBox Kilograms to Stones     ID
    ${inputLGlID}     CPR.Return the needed element repository value     InputBox Liters to Gallons     ID
    ${inputLPtID}     CPR.Return the needed element repository value     InputBox Liters to Pints     ID
    ${inputMFtID}     CPR.Return the needed element repository value     InputBox Meters to Feet     ID
    ${inputMInID}     CPR.Return the needed element repository value     InputBox Meters to Inches     ID

    @{ELEMENTS_TO_VERIFY}    Create List
    Append To List     ${ELEMENTS_TO_VERIFY}     ${inputC°ID}
    Insert Into List     ${ELEMENTS_TO_VERIFY}     0     ${inputF°ID}
    Append To List     ${ELEMENTS_TO_VERIFY}     ${inputKgLbsID}
    Insert Into List     ${ELEMENTS_TO_VERIFY}     0     ${inputKgStID}
    Append To List     ${ELEMENTS_TO_VERIFY}     ${inputLGlID}
    Insert Into List     ${ELEMENTS_TO_VERIFY}     0     ${inputLPtID}
    Append To List     ${ELEMENTS_TO_VERIFY}     ${inputMFtID}
    Insert Into List     ${ELEMENTS_TO_VERIFY}     0     ${inputMInID}

    ${lengthOfProperties}=     Get Length     ${ELEMENTS_TO_VERIFY}
    Log To Console     ${lengthOfProperties}
    FOR    ${INDEX}      IN RANGE      0      ${lengthOfProperties}
          Log To Console     ${ELEMENTS_TO_VERIFY}[${INDEX}]
          Should Be Equal As Strings     ${ELEMENTS_TO_VERIFY}[${INDEX}]     ${ELEMENTS_TO_VERIFY}[${INDEX}]
    END

    FOR  ${elementID}  IN  @{ELEMENTS_TO_VERIFY}
        log to console    ${elementID}
        Element Should Be Enabled    id:${elementID}
    END

    Log To Console     Calculations page loaded successfully
    # TO USE LATER ---> ${titlePageContainerElementID}     Get From Dictionary     ${titlePageContainerElement}     ID

# Conversion from CELSIUS degrees to FARENHEIT degrees
the conversion of ${celsiusDegrees} ° C to ° F shows the ${faranheitDegreesResult} result
    # Test the ° conversion from C to F on the Calculations page
    [Documentation]    Using the browser '${browser}' validate the conversion from C° to F°.
    # Assign the locator values for the needed elements
    ${inputC°ID}     CPR.Return the needed element repository value     InputBox Degrees Celsius     ID
    ${buttonConvertToF°XPath}     CPR.Return the needed element repository value     Button Convert to Farenheit     XPATH
    ${resultConvertToF°ID}     CPR.Return the needed element repository value     TextBox Result Celsius     ID
    # Start the conversion test
    Log To Console    Add the value '${celsiusDegrees}' to the C° input
    Element Should Be Enabled    id:${inputC°ID}
    #Press Key    id:${inputC°ID}    ${celsiusDegrees}   # Add the needed input value
    Custom set text value to an input     id     ${inputC°ID}     ${celsiusDegrees}
    Wait Until Element Is Enabled     id:${inputC°ID}
    Wait Until Element Is Visible     id:${inputC°ID}
    Element Should Be Enabled   xpath=${buttonConvertToF°XPath}
    Click Element    xpath=${buttonConvertToF°XPath}    # Click the conversion button
    Log To Console    Click the convert button from Celsius to Farenheit
    Wait Until Element Is Enabled     id:${resultConvertToF°ID}
    Wait Until Element Is Visible     id:${resultConvertToF°ID}
    ${valueFound}=    Get Value     id=${resultConvertToF°ID}    # Retrieve the result input box value
    ${valueToVerify}=     Convert To String     ${valueFound}
    ${resultToVerify}=     Convert To String     ${faranheitDegreesResult}
    Log To Console    Get the result input box value as '${valueToVerify}'
    Should Be Equal     ${valueToVerify}   ${resultToVerify}        # Validate the result value

# Conversion from FARENHEIT degrees to CELSIUS degrees
the conversion of ${farenheitDegrees} ° F to ° C shows the ${celsiusDegreesResult} result
    # Test the ° conversion from F to C on the Calculations page
    [Documentation]    Using the browser '${browser}' validate the conversion from C° to F°.
    # Assign the locator values for the needed elements
    ${inputF°ID}     CPR.Return the needed element repository value     InputBox Degrees Farenheit     ID
    ${buttonConvertToC°XPath}     CPR.Return the needed element repository value     Button Convert to Celsius     XPATH
    ${resultConvertToC°ID}     CPR.Return the needed element repository value     TextBox Result Farenheit     ID
    # Start the conversion test
    Log To Console    Add the value '${farenheitDegrees}' to the F° input
    Element Should Be Enabled    id:${inputF°ID}
    #Press Key    id:${inputF°ID}    ${farenheitDegrees}   # Add the needed input value
    Custom set text value to an input     id     ${inputF°ID}     ${farenheitDegrees}
    Wait Until Element Is Enabled     id:${inputF°ID}
    Wait Until Element Is Visible     id:${inputF°ID}
    Element Should Be Enabled   xpath=${buttonConvertToC°XPath}
    Click Element    xpath=${buttonConvertToC°XPath}    # Click the conversion button
    Log To Console    Click the convert button from Farenheit to Celsius
    Wait Until Element Is Enabled     id:${resultConvertToC°ID}
    Wait Until Element Is Visible     id:${resultConvertToC°ID}
    ${valueToVerify}=    Get Value     id=${resultConvertToC°ID}    # Retrieve the result input box value
    Log To Console    Get the result input box value as '${valueToVerify}'
    Should Be Equal As Strings     ${valueToVerify}   ${celsiusDegreesResult}       # Validate the result value

# Conversion from KILOGRAMS to POUNDS
the conversion of ${kilograms} Kg to Lbs shows the ${poundsResult} result
    # Test the ° conversion from KILOGRAMS to POUNDS on the Calculations page
    [Documentation]    Using the browser '${browser}' validate the conversion from Kg to Lbs.
    # Assign the locator values for the needed elements
    ${inputKgID}     CPR.Return the needed element repository value     InputBox Kilograms to Pounds     ID
    ${buttonConvertToLbsXPath}     CPR.Return the needed element repository value     Button Convert to Pounds     XPATH
    ${resultConvertToLbsID}     CPR.Return the needed element repository value     TextBox Result Kilograms to Pounds     ID
    # Start the conversion test
    Log To Console    Add the value '${kilograms}' to the Kgs input
    Element Should Be Enabled    id:${inputKgID}
    #Press Key    id:${inputKgID}    ${kilograms}   # Add the needed input value
    Custom set text value to an input     id     ${inputKgID}     ${kilograms}
    Wait Until Element Is Enabled     id:${inputKgID}
    Wait Until Element Is Visible     id:${inputKgID}
    Element Should Be Enabled   xpath=${buttonConvertToLbsXPath}
    Click Element    xpath=${buttonConvertToLbsXPath}    # Click the conversion button
    Log To Console    Click the convert button from Kilograms to Pounds
    Wait Until Element Is Enabled     id:${resultConvertToLbsID}
    Wait Until Element Is Visible     id:${resultConvertToLbsID}
    ${valueToVerify}=    Get Value     id=${resultConvertToLbsID}    # Retrieve the result input box value
    Log To Console    Get the result input box value as '${valueToVerify}'
    Should Be Equal As Strings     ${valueToVerify}   ${poundsResult}       # Validate the result value

# Conversion from KILOGRAMS to STONES
the conversion of ${kilograms} Kg to St shows the ${stonesResult} result
    # Test the ° conversion from KILOGRAMS to STONES on the Calculations page
    [Documentation]    Using the browser '${browser}' validate the conversion from Kg to Lbs.
    # Assign the locator values for the needed elements
    ${inputKgID}     CPR.Return the needed element repository value     InputBox Kilograms to Stones     ID
    ${buttonConvertToStXPath}     CPR.Return the needed element repository value     Button Convert to Stones     XPATH
    ${resultConvertToStID}     CPR.Return the needed element repository value     TextBox Result Kilograms to Stones     ID
    # Start the conversion test
    Log To Console    Add the value '${kilograms}' to the Kgs input
    Element Should Be Enabled    id:${inputKgID}
    #Press Key    id:${inputKgID}    ${kilograms}   # Add the needed input value
    Custom set text value to an input     id     ${inputKgID}     ${kilograms}
    Wait Until Element Is Enabled     id:${inputKgID}
    Wait Until Element Is Visible     id:${inputKgID}
    Element Should Be Enabled   xpath=${buttonConvertToStXPath}
    Click Element    xpath=${buttonConvertToStXPath}    # Click the conversion button
    Log To Console    Click the convert button from Kilograms to Stones
    Wait Until Element Is Enabled     id:${resultConvertToStID}
    Wait Until Element Is Visible     id:${resultConvertToStID}
    ${valueToVerify}=    Get Value     id=${resultConvertToStID}    # Retrieve the result input box value
    Log To Console    Get the result input box value as '${valueToVerify}'
    Should Be Equal As Strings     ${valueToVerify}   ${stonesResult}       # Validate the result value

# Conversion from LITERS degrees to GALLONS degrees
the conversion of ${liters} L to Gl shows the ${galonsResult} result
    # Test the ° conversion from L to Gl on the Calculations page
    [Documentation]    Using the browser '${browser}' validate the conversion from L to Gl.
    # Assign the locator values for the needed elements
    ${inputLtID}     CPR.Return the needed element repository value     InputBox Liters to Gallons     ID
    ${buttonConvertToGlXPath}     CPR.Return the needed element repository value     Button Convert to Gallons     XPATH
    ${resultConvertToGlID}     CPR.Return the needed element repository value     TextBox Result Liters to Gallons     ID
    # Start the conversion test
    Log To Console    Add the value '${liters}' to the L input
    Element Should Be Enabled    id:${inputLtID}
    #Press Key    id:${inputLtID}    ${liters}   # Add the needed input value
    Custom set text value to an input     id     ${inputLtID}     ${liters}
    Wait Until Element Is Enabled     id:${inputLtID}
    Wait Until Element Is Visible     id:${inputLtID}
    Element Should Be Enabled   xpath=${buttonConvertToGlXPath}
    Click Element    xpath=${buttonConvertToGlXPath}    # Click the conversion button
    Log To Console    Click the convert button from Liters to Gallons
    Wait Until Element Is Enabled     id:${resultConvertToGlID}
    Wait Until Element Is Visible     id:${resultConvertToGlID}
    ${valueToVerify}=    Get Value     id=${resultConvertToGlID}    # Retrieve the result input box value
    Log To Console    Get the result input box value as '${valueToVerify}'
    Should Be Equal As Strings     ${valueToVerify}   ${galonsResult}       # Validate the result value

# Conversion from LITERS degrees to PINTS degrees
the conversion of ${liters} L to Pt shows the ${pintsResult} result
    # Test the ° conversion from L to Pt on the Calculations page
    [Documentation]    Using the browser '${browser}' validate the conversion from L to Pt.
    # Assign the locator values for the needed elements
    ${inputLtID}     CPR.Return the needed element repository value     InputBox Liters to Pints     ID
    ${buttonConvertToPtXPath}     CPR.Return the needed element repository value     Button Convert to Pints     XPATH
    ${resultConvertToPtID}     CPR.Return the needed element repository value     TextBox Result Liters to Pints     ID
    # Start the conversion test
    Log To Console    Add the value '${liters}' to the L input
    Element Should Be Enabled    id:${inputLtID}
    #Press Key    id:${inputLtID}    ${liters}   # Add the needed input value
    Custom set text value to an input     id     ${inputLtID}     ${liters}
    Wait Until Element Is Enabled     id:${inputLtID}
    Wait Until Element Is Visible     id:${inputLtID}
    Element Should Be Enabled   xpath=${buttonConvertToPtXPath}
    Click Element    xpath=${buttonConvertToPtXPath}    # Click the conversion button
    Log To Console    Click the convert button from Liters to Pints
    Wait Until Element Is Enabled     id:${resultConvertToPtID}
    Wait Until Element Is Visible     id:${resultConvertToPtID}
    ${valueToVerify}=    Get Value     id=${resultConvertToPtID}    # Retrieve the result input box value
    Log To Console    Get the result input box value as '${valueToVerify}'
    Should Be Equal As Strings     ${valueToVerify}   ${pintsResult}       # Validate the result value

# Conversion from METERS to FEET
the conversion of ${meters} M to Ft shows the ${feetResult} result
    # Test the ° conversion from M to Ft on the Calculations page
    [Documentation]    Using the browser '${browser}' validate the conversion from M to Ft.
    # Assign the locator values for the needed elements
    ${inputMID}     CPR.Return the needed element repository value     InputBox Meters to Feet     ID
    ${buttonConvertToFtXPath}     CPR.Return the needed element repository value     Button Convert to Feet     XPATH
    ${resultConvertToFtID}     CPR.Return the needed element repository value     TextBox Result Meters to Feet     ID
    # Start the conversion test
    Log To Console    Add the value '${meters}' to the M input
    Element Should Be Enabled    id:${inputMID}
    Custom set text value to an input     id     ${inputMID}     ${meters}
    #Press Key    id:${inputMID}    ${meters}   # Add the needed input value
    Wait Until Element Is Enabled     id:${inputMID}
    Wait Until Element Is Visible     id:${inputMID}
    Element Should Be Enabled   xpath=${buttonConvertToFtXPath}
    Custom click on an element     xpath     ${buttonConvertToFtXPath}    # Click the conversion button
    #Click Element    xpath=${buttonConvertToFtXPath}    # Click the conversion button
    Log To Console    Click the convert button from Meters to Feet
    Wait Until Element Is Enabled     id:${resultConvertToFtID}
    Wait Until Element Is Visible     id:${resultConvertToFtID}
    ${valueToVerify}=    Get Value     id=${resultConvertToFtID}    # Retrieve the result input box value
    Log To Console    Get the result input box value as '${valueToVerify}'
    Should Be Equal As Strings     ${valueToVerify}   ${feetResult}       # Validate the result value

# Conversion from METERS to INCHES
the conversion of ${meters} M to In shows the ${inchesResult} result
    # Test the ° conversion from M to In on the Calculations page
    [Documentation]    Using the browser '${browser}' validate the conversion from M to In.
    # Assign the locator values for the needed elements
    ${inputMID}     CPR.Return the needed element repository value     InputBox Meters to Inches     ID
    ${buttonConvertToInXPath}     CPR.Return the needed element repository value     Button Convert to Inches     XPATH
    ${resultConvertToInID}     CPR.Return the needed element repository value     TextBox Result Meters to Inches     ID
    # Start the conversion test
    Log To Console    Add the value '${meters}' to the M input
    Element Should Be Enabled    id:${inputMID}
    #Press Key    id:${inputMID}    ${meters}   # Add the needed input value
    Custom set text value to an input     id     ${inputMID}     ${meters}
    Wait Until Element Is Enabled     id:${inputMID}
    Wait Until Element Is Visible     id:${inputMID}
    Element Should Be Enabled   xpath=${buttonConvertToInXPath}
    Custom click on an element     xpath     ${buttonConvertToInXPath}    # Click the conversion button
    #Click Element    xpath=${buttonConvertToInXPath}    # Click the conversion button
    Log To Console    Click the convert button from Meters to Feet
    Wait Until Element Is Enabled     id:${resultConvertToInID}
    Wait Until Element Is Visible     id:${resultConvertToInID}
    ${valueToVerify}=    Get Value     id=${resultConvertToInID}    # Retrieve the result input box value
    Log To Console    Get the result input box value as '${valueToVerify}'
    Should Be Equal As Strings     ${valueToVerify}   ${inchesResult}       # Validate the result value

# Press the clear all inputs button on the Calculations page
the Clear All button is pressed
    # Test the click on the button to clear all inputs
    [Documentation]    Using the browser '${browser}' click the 'Clear All' button.
    # Assign the locator values for the needed elements
    ${clearAllID}     CPR.Return the needed element repository value     Button Clear All     ID
    # Start the clear all test
    Wait Until Element Is Enabled     id:${clearAllID}
    Custom click on an element     id     ${clearAllID}    # Click the Clear All button
    Log To Console    Click the 'Clear all' button

# Validate that all inputs on the Calculations page are empty
the inputs on the Calculations page are empty
    # Verify all inputs
    [Documentation]    Using the browser '${browser}' verify that all inputs on the Calculations page are empty.
    # Assign the locator values for the needed elements
    ${inputC°ID}     CPR.Return the needed element repository value     InputBox Degrees Celsius     ID
    ${resultConvertToF°ID}     CPR.Return the needed element repository value     TextBox Result Celsius     ID
    ${inputF°ID}     CPR.Return the needed element repository value     InputBox Degrees Farenheit     ID
    ${resultConvertToC°ID}     CPR.Return the needed element repository value     TextBox Result Farenheit     ID
    ${inputKgLbsID}     CPR.Return the needed element repository value     InputBox Kilograms to Pounds     ID
    ${resultConvertToLbsID}     CPR.Return the needed element repository value     TextBox Result Kilograms to Pounds     ID
    ${inputKgStID}     CPR.Return the needed element repository value     InputBox Kilograms to Stones     ID
    ${resultConvertToStID}     CPR.Return the needed element repository value     TextBox Result Kilograms to Stones     ID
    ${inputLtGlID}     CPR.Return the needed element repository value     InputBox Liters to Gallons     ID
    ${resultConvertToGlID}     CPR.Return the needed element repository value     TextBox Result Liters to Gallons     ID
    ${inputLtPtID}     CPR.Return the needed element repository value     InputBox Liters to Pints     ID
    ${resultConvertToPtID}     CPR.Return the needed element repository value     TextBox Result Liters to Pints     ID
    ${inputMFtID}     CPR.Return the needed element repository value     InputBox Meters to Feet     ID
    ${resultConvertToFtID}     CPR.Return the needed element repository value     TextBox Result Meters to Feet     ID
    ${inputMInID}     CPR.Return the needed element repository value     InputBox Meters to Inches     ID
    ${resultConvertToInID}     CPR.Return the needed element repository value     TextBox Result Meters to Inches     ID
    # Start the validations test
    ${inputC°IDValueToVerify}=    Get Value     id=${inputC°ID}    # Retrieve the result input box value
    Should Be Empty     ${inputC°IDValueToVerify}
    ${resultConvertToF°IDValueToVerify}=    Get Value     id=${resultConvertToF°ID}    # Retrieve the result input box value
    Should Be Empty     ${resultConvertToF°IDValueToVerify}     # Validate the result value

    ${inputF°IDValueToVerify}=    Get Value     id=${inputF°ID}    # Retrieve the result input box value
    Should Be Empty     ${inputF°IDValueToVerify}
    ${resultConvertToC°IDValueToVerify}=    Get Value     id=${resultConvertToC°ID}    # Retrieve the result input box value
    Should Be Empty     ${resultConvertToC°IDValueToVerify}     # Validate the result value

    ${inputKgLbsIDValueToVerify}=    Get Value     id=${inputKgLbsID}    # Retrieve the result input box value
    Should Be Empty     ${inputKgLbsIDValueToVerify}
    ${resultConvertToLbsIDValueToVerify}=    Get Value     id=${resultConvertToLbsID}    # Retrieve the result input box value
    Should Be Empty     ${resultConvertToLbsIDValueToVerify}     # Validate the result value

    ${inputKgStIDValueToVerify}=    Get Value     id=${inputKgStID}    # Retrieve the result input box value
    Should Be Empty     ${inputKgStIDValueToVerify}
    ${resultConvertToStIDValueToVerify}=    Get Value     id=${resultConvertToStID}    # Retrieve the result input box value
    Should Be Empty     ${resultConvertToStIDValueToVerify}     # Validate the result value

    ${inputLtPtIDValueToVerify}=    Get Value     id=${inputLtGlID}    # Retrieve the result input box value
    Should Be Empty     ${inputLtPtIDValueToVerify}
    ${resultConvertToGlIDValueToVerify}=    Get Value     id=${resultConvertToGlID}    # Retrieve the result input box value
    Should Be Empty     ${resultConvertToGlIDValueToVerify}     # Validate the result value

    ${inputLtPtIDValueToVerify}=    Get Value     id=${inputLtPtID}    # Retrieve the result input box value
    Should Be Empty     ${inputLtPtIDValueToVerify}
    ${resultConvertToPtIDValueToVerify}=    Get Value     id=${resultConvertToPtID}    # Retrieve the result input box value
    Should Be Empty     ${resultConvertToPtIDValueToVerify}     # Validate the result value

    ${inputMFtIDValueToVerify}=    Get Value     id=${inputMFtID}    # Retrieve the result input box value
    Should Be Empty     ${inputMFtIDValueToVerify}
    ${resultConvertToFtIDValueToVerify}=    Get Value     id=${resultConvertToFtID}    # Retrieve the result input box value
    Should Be Empty     ${resultConvertToFtIDValueToVerify}     # Validate the result value

    ${inputMInIDValueToVerify}=    Get Value     id=${inputMInID}    # Retrieve the result input box value
    Should Be Empty     ${inputMInIDValueToVerify}
    ${resultConvertToInIDValueToVerify}=    Get Value     id=${resultConvertToInID}    # Retrieve the result input box value
    Should Be Empty     ${resultConvertToInIDValueToVerify}     # Validate the result value

    Log To Console    Validated that all inputs are empty on the Calculations page