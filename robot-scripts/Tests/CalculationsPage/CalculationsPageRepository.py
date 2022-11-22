#
try:
    from robot.libraries.BuiltIn import BuiltIn
    from robot.libraries.BuiltIn import _Misc
    import robot.api.logger as logger
    from robot.api.deco import keyword
    ROBOT = False
except Exception:
    ROBOT = False

class CalculationsPageRepository:

    def __init__(self):
        BuiltIn().log_to_console("Initialize the 'CalculationsPageRepository' class.")

    @keyword("Return the needed element repository value")
    def return_needed_value_for_element(self, element, neededValue = "ID"):
        BuiltIn().log_to_console("Get the repository values for the element named: " + element)
        if element == "InputBox Degrees Celsius":
            a = {
                "number": 1,
                "description": "Input Box - Celsius",
                "ID": "celsiusInputBox",
                "class": None,
                "CSS": "#celsiusInputBox",
                "XPATH": "//input[@id='celsiusInputBox']",
                "controlType": "input",
                "value": None
            }
        elif element == "InputBox Degrees Farenheit":
            a = {
                "number": 2,
                "description": "Input Box - Farenheit",
                "ID": "fahrenheitInputBox",
                "class": None,
                "CSS": "#fahrenheitInputBox",
                "XPATH": "//input[@id='fahrenheitInputBox']",
                "controlType": "input",
                "value": None
            }
        elif element == "InputBox Kilograms to Pounds":
            a = {
                "number": 3,
                "description": "Input Box - Kilograms to Pounds",
                "ID": "kilogramsToPoundsInputBox",
                "class": None,
                "CSS": "#kilogramsToPoundsInputBox",
                "XPATH": "//input[@id=''kilogramsToPoundsInputBox'']",
                "controlType": "input",
                "value": None
            }
        elif element == "InputBox Kilograms to Stones":
            a = {
                "number": 4,
                "description": "Input Box - Kilograms to Stones",
                "ID": "kilogramsToStonesInputBox",
                "class": None,
                "CSS": "#kilogramsToStonesInputBox",
                "XPATH": "//input[@id=''kilogramsToStonesInputBox'']",
                "controlType": "input",
                "value": None
            }
        elif element == "InputBox Liters to Gallons":
            a = {
                "number": 5,
                "description": "Input Box - Liters to Gallons",
                "ID": "litresToGallonsInputBox",
                "class": None,
                "CSS": "#litresToGallonsInputBox",
                "XPATH": "//input[@id=''litresToGallonsInputBox'']",
                "controlType": "input",
                "value": None
            }
        elif element == "InputBox Liters to Pints":
            a = {
                "number": 6,
                "description": "Input Box - Liters to Pints",
                "ID": "litresToPintsInputBox",
                "class": None,
                "CSS": "#litresToPintsInputBox",
                "XPATH": "//input[@id=''litresToPintsInputBox'']",
                "controlType": "input",
                "value": None
            }
        elif element == "InputBox Meters to Feet":
            a = {
                "number": 7,
                "description": "Input Box - Meters to Feet",
                "ID": "metersToFeetInputBox",
                "class": None,
                "CSS": "#metersToFeetInputBox",
                "XPATH": "//input[@id=''metersToFeetInputBox'']",
                "controlType": "input",
                "value": None
            }
        elif element == "InputBox Meters to Inches":
            a = {
                "number": 8,
                "description": "Input Box - Meters to Inches",
                "ID": "metersToInchesInputBox",
                "class": None,
                "CSS": "#metersToInchesInputBox",
                "XPATH": "//input[@id=''metersToInchesInputBox'']",
                "controlType": "input",
                "value": None
            }
        elif element == "TextBox Result Celsius":
            a = {
                "number": 9,
                "description": "Result - Celsius",
                "ID": "celsiusToFarenheitResult",
                "class": None,
                "CSS": "#celsiusToFarenheitResult",
                "XPATH": "//output[@id=''celsiusToFarenheitResult'']",
                "controlType": "output",
                "value": None
            }
        elif element == "TextBox Result Farenheit":
            a = {
                "number": 10,
                "description": "Result - Farenheit",
                "ID": "farenheitToCelsiusResult",
                "class": None,
                "CSS": "#farenheitToCelsiusResult",
                "XPATH": "//output[@id=''farenheitToCelsiusResult'']",
                "controlType": "output",
                "value": None
            }
        elif element == "TextBox Result Kilograms to Pounds":
            a = {
                "number": 11,
                "description": "Result - Kilograms to Pounds",
                "ID": "kilogramsToPoundsResult",
                "class": None,
                "CSS": "#kilogramsToPoundsResult",
                "XPATH": "//output[@id=''kilogramsToPoundsResult'']",
                "controlType": "output",
                "value": None
            }
        elif element == "TextBox Result Kilograms to Stones":
            a = {
                "number": 12,
                "description": "Result - Kilograms to Stones",
                "ID": "kilogramsToStonesResult",
                "class": None,
                "CSS": "#kilogramsToStonesResult",
                "XPATH": "//output[@id=''kilogramsToStonesResult'']",
                "controlType": "output",
                "value": None
            }
        elif element == "TextBox Result Liters to Gallons":
            a = {
                "number": 13,
                "description": "Result - Liters to Gallons",
                "ID": "litresToGallonsResult",
                "class": None,
                "CSS": "#litresToGallonsResult",
                "XPATH": "//output[@id=''litresToGallonsResult'']",
                "controlType": "output",
                "value": None
            }
        elif element == "TextBox Result Liters to Pints":
            a = {
                "number": 14,
                "description": "Result - Liters to Pints",
                "ID": "litresToPintsResult",
                "class": None,
                "CSS": "#litresToPintsResult",
                "XPATH": "//output[@id=''litresToPintsResult'']",
                "controlType": "output",
                "value": None
            }
        elif element == "TextBox Result Meters to Feet":
            a = {
                "number": 15,
                "description": "Result - Meters to Feet",
                "ID": "metersToFeetResult",
                "class": None,
                "CSS": "#metersToFeetResult",
                "XPATH": "//output[@id=''metersToFeetResult'']",
                "controlType": "output",
                "value": None
            }
        elif element == "TextBox Result Meters to Inches":
            a = {
                "number": 16,
                "description": "Result - Meters to Inches",
                "ID": "metersToInchesResult",
                "class": None,
                "CSS": "#metersToInchesResult",
                "XPATH": "//output[@id=''metersToInchesResult'']",
                "controlType": "output",
                "value": None
            }
        elif element == "Button Convert to Farenheit":
            a = {
                "number": 17,
                "description": "Button - Convert to Farenheit",
                "ID": None,
                "class": "buttonsForConvertingOnTheCalculationsPage",
                "CSS": "#celsiusInputBox + .buttonsForConvertingOnTheCalculationsPage",
                "XPATH": "//input[contains(@value, 'Convert to Fahrenheit') and @class='buttonsForConvertingOnTheCalculationsPage']",
                "controlType": "input",
                "value": "Convert to Fahrenheit"
            }
        elif element == "Button Convert to Celsius":
            a = {
                "number": 18,
                "description": "Button - Convert to Celsius",
                "ID": None,
                "class": "buttonsForConvertingOnTheCalculationsPage",
                "CSS": "#fahrenheitInputBox + .buttonsForConvertingOnTheCalculationsPage",
                "XPATH": "//input[contains(@value, 'Convert to Celsius') and @class='buttonsForConvertingOnTheCalculationsPage']",
                "controlType": "input",
                "value": "Convert to Celsius"
            }
        elif element == "Button Convert to Pounds":
            a = {
                "number": 19,
                "description": "Button - Convert to Pounds",
                "ID": None,
                "class": "buttonsForConvertingOnTheCalculationsPage",
                "CSS": "#kilogramsToPoundsInputBox + .buttonsForConvertingOnTheCalculationsPage",
                "XPATH": "//input[contains(@value, 'Convert to Pounds') and @class='buttonsForConvertingOnTheCalculationsPage']",
                "controlType": "input",
                "value": "Convert to Pounds"
            }
        elif element == "Button Convert to Stones":
            a = {
                "number": 20,
                "description": "Button - Convert to Stones",
                "ID": None,
                "class": "buttonsForConvertingOnTheCalculationsPage",
                "CSS": "#kilogramsToStonesInputBox + .buttonsForConvertingOnTheCalculationsPage",
                "XPATH": "//input[contains(@value, 'Convert to Stones') and @class='buttonsForConvertingOnTheCalculationsPage']",
                "controlType": "input",
                "value": "Convert to Stones"
            }
        elif element == "Button Convert to Gallons":
            a = {
                "number": 21,
                "description": "Button - Convert to Gallons",
                "ID": None,
                "class": "buttonsForConvertingOnTheCalculationsPage",
                "CSS": "#litresToGallonsInputBox + .buttonsForConvertingOnTheCalculationsPage",
                "XPATH": "//input[contains(@value, 'Convert to Gallons') and @class='buttonsForConvertingOnTheCalculationsPage']",
                "controlType": "input",
                "value": "Convert to Gallons'"
            }
        elif element == "Button Convert to Pints":
            a = {
                "number": 22,
                "description": "Button - Convert to Pints",
                "ID": None,
                "class": "buttonsForConvertingOnTheCalculationsPage",
                "CSS": "#litresToPintsInputBox + .buttonsForConvertingOnTheCalculationsPage",
                "XPATH": "//input[contains(@value, 'Convert to Pints') and @class='buttonsForConvertingOnTheCalculationsPage']",
                "controlType": "input",
                "value": "Convert to Pints"
            }
        elif element == "Button Convert to Feet":
            a = {
                "number": 23,
                "description": "Button - Convert to Feet",
                "ID": None,
                "class": "buttonsForConvertingOnTheCalculationsPage",
                "CSS": "#metersToFeetInputBox + .buttonsForConvertingOnTheCalculationsPage",
                "XPATH": "//input[contains(@value, 'Convert to Feet') and @class='buttonsForConvertingOnTheCalculationsPage']",
                "controlType": "input",
                "value": "Convert to Feet'"
            }
        elif element == "Button Convert to Inches":
            a = {
                "number": 24,
                "description": "Button - Convert to Inches",
                "ID": None,
                "class": "buttonsForConvertingOnTheCalculationsPage",
                "CSS": "#metersToInchesInputBox + .buttonsForConvertingOnTheCalculationsPage",
                "XPATH": "//input[contains(@value, 'Convert to Inches') and @class='buttonsForConvertingOnTheCalculationsPage']",
                "controlType": "input",
                "value": "Convert to Inches"
            }
        elif element == "Button Clear All":
            a = {
                "number": 25,
                "description": "Button - Clear all elements on the page",
                "ID": "buttonClearAllFieldsOnCalculationsPage",
                "class": None,
                "CSS": "#buttonClearAllFieldsOnCalculationsPage",
                "XPATH": "//input[@id = 'buttonClearAllFieldsOnCalculationsPage']",
                "controlType": "input",
                "value": "Clear all fields on the page"
            }
        elif element == "Select List of cities":
            a = {
                "number": 26,
                "description": "Select - List of cities control",
                "ID": "listOfCitiesSelectControl",
                "class": None,
                "CSS": "#listOfCitiesSelectControl",
                "XPATH": "//input[@id = 'listOfCitiesSelectControl' and contains(@name, 'listOfCities')]",
                "controlType": "select",
                "value": None
            }
        elif element == "Checkbox summertime":
            a = {
                "number": 27,
                "description": "Checkbox - List of cities 'Is it summertime?'",
                "ID": "checkBoxDaylightSavings",
                "class": None,
                "CSS": "#checkBoxDaylightSavings",
                "XPATH": "//input[@id = 'checkBoxDaylightSavings' and @name = 'chkDaylightSaving']",
                "controlType": "input",
                "value": None
            }
        elif element == "TextBox List of Cities Result":
            a = {
                "number": 28,
                "description": "Text Container - List of cities result",
                "ID": "timeInDifferentCities",
                "class": None,
                "CSS": "#timeInDifferentCities",
                "XPATH": "//div[@id = 'timeInDifferentCities'",
                "controlType": "div",
                "value": None
            }
        return a[neededValue]