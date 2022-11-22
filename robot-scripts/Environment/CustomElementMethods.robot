*** Settings ***
Library           SeleniumLibrary
Library           String
Library           Process
Library           Collections

*** Keywords ***
# Custom click on an element that also scrolls the element in the middle of the screen
Custom click on an element
    [Documentation]    Custom click on an element found by a certain locator strategy and value.
    [Arguments]     ${locatorStrategy}     ${locatorValue}
    Log To Console    Scroll into view the element having locator strategy '${locatorStrategy}' and the value '${locatorValue}'
    Element Should Be Enabled     ${locatorStrategy}:${locatorValue}
    Set Focus To Element     ${locatorStrategy}:${locatorValue}
    Scroll Element Into View     ${locatorStrategy}:${locatorValue}
    IF    '${locatorStrategy}' == 'xpath'
        #Execute JavaScript     $x("${locatorValue}")[0].scrollIntoView({behavior: 'auto', block: 'center', inline: 'center'});
        Execute JavaScript     document.evaluate("${locatorValue}", document, null, XPathResult.ORDERED_NODE_SNAPSHOT_TYPE, null).snapshotItem(0).scrollIntoView({behavior: 'auto', block: 'center', inline: 'center'});
    ELSE IF    '${locatorStrategy}' == 'id'
        Execute JavaScript     document.getElementById('${locatorValue}').scrollIntoView({behavior: 'auto', block: 'center', inline: 'center'});
    END
    Click Element     ${locatorStrategy}:${locatorValue}
    Log To Console    Click the element having locator strategy '${locatorStrategy}' and the locator value '${locatorValue}'

# Custom set text in an input element that also scrolls the element in the middle of the screen
Custom set text value to an input
    [Documentation]    Custom set text value in an element found by a certain locator strategy and value.
    [Arguments]     ${locatorStrategy}     ${locatorValue}     ${valueToSet}
    Log To Console    Scroll into view the element having locator strategy '${locatorStrategy}' and the value '${locatorValue}'
    Element Should Be Enabled     ${locatorStrategy}:${locatorValue}
    Set Focus To Element     ${locatorStrategy}:${locatorValue}
    Scroll Element Into View     ${locatorStrategy}:${locatorValue}
    IF     '${locatorStrategy}' == 'xpath'
        Execute JavaScript     document.evaluate("${locatorValue}", document, null, XPathResult.ORDERED_NODE_SNAPSHOT_TYPE, null).snapshotItem(0).scrollIntoView({behavior: 'auto', block: 'center', inline: 'center'});
    ELSE IF     '${locatorStrategy}' == 'id'
        Execute JavaScript     document.getElementById('${locatorValue}').scrollIntoView({behavior: 'auto', block: 'center', inline: 'center'});
    END
    Press Key    ${locatorStrategy}:${locatorValue}    ${valueToSet}
    Log To Console    Set the value '${valueToSet}' in the input box having locator strategy '${locatorStrategy}' and the locator value '${locatorValue}'