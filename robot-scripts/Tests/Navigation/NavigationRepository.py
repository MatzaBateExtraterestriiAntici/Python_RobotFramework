#
try:
    from robot.libraries.BuiltIn import BuiltIn
    from robot.libraries.BuiltIn import _Misc
    import robot.api.logger as logger
    from robot.api.deco import keyword
    ROBOT = False
except Exception:
    ROBOT = False

class NavigationRepository:

    def __init__(self):
        BuiltIn().log_to_console("Initialize the 'NavigationRepository' class.")

    @keyword("Return the needed element repository value")
    def return_needed_value_for_element(self, element, neededValue = "ID"):
        BuiltIn().log_to_console("Get the repository values for the element named: " + element)
        if element == "Navigation Menu":
            a = {
                "number": 1,
                "description": "Navigation Menu (header)",
                "ID": "navigationMenu",
                "class": "scrollmenu",
                "CSS": "#navigationMenu.scrollmenu",
                "XPATH": "//div[@id='navigationMenu' and @class='scrollmenu']",
                "controlType": "div",
                "value": None
            }
        elif element == "Header image":
            a = {
                "number": 2,
                "description": "Header image",
                "ID": "headerImage",
                "class": "header-img",
                "CSS": "#headerImage.header-img",
                "XPATH": "//picture[@id='headerImage' and @class='header-img']",
                "controlType": "picture",
                "value": None
            }
        elif element == "Navigation Menu Home button":
            a = {
                "number": 4,
                "description": "Navigation Menu (header) - Home button",
                "ID": "home",
                "class": None,
                "CSS": "#home",
                "XPATH": "//a[@id='home']",
                "controlType": "a",
                "value": None
            }
        elif element == "Navigation Menu Lists button":
            a = {
                "number": 5,
                "description": "Navigation Menu (header) - Lists button",
                "ID": "lists",
                "class": None,
                "CSS": "#lists",
                "XPATH": "//a[@id='lists']",
                "controlType": "a",
                "value": None
            }
        elif element == "Navigation Menu Calculations button":
            a = {
                "number": 6,
                "description": "Navigation Menu (header) - Calculations button",
                "ID": "calculations",
                "class": None,
                "CSS": "#calculations",
                "XPATH": "//a[@id='calculations']",
                "controlType": "a",
                "value": None
            }
        elif element == "Navigation Menu Databases dropdown":
            a = {
                "number": 7,
                "description": "Navigation Menu (header) - Databases dropdown",
                "ID": "navigationMenuDatabasesDropdown",
                "class": "dropdown",
                "CSS": "#navigationMenuDatabasesDropdown.dropdown",
                "XPATH": "//div[@id='calculations' and @class='dropdown']",
                "controlType": "div",
                "value": None
            }
        elif element == "Navigation Menu Comments button":
            a = {
                "number": 8,
                "description": "Navigation Menu (header) - Comments button",
                "ID": "comments",
                "class": None,
                "CSS": "#comments",
                "XPATH": "//a[@id='comments']",
                "controlType": "a",
                "value": None
            }
        elif element == "Navigation Menu Expenses button":
            a = {
                "number": 9,
                "description": "Navigation Menu (header) - Expenses button",
                "ID": "expenses",
                "class": None,
                "CSS": "#expenses",
                "XPATH": "//a[@id='expenses']",
                "controlType": "a",
                "value": None
            }
        elif element == "Navigation Menu Employees button":
            a = {
                "number": 10,
                "description": "Navigation Menu (header) - Employees button",
                "ID": "employees",
                "class": None,
                "CSS": "#employees",
                "XPATH": "//a[@id='employees']",
                "controlType": "a",
                "value": None
            }
        elif element == "Navigation Menu Contact button":
            a = {
                "number": 11,
                "description": "Navigation Menu (header) - Contact button",
                "ID": "contact",
                "class": None,
                "CSS": "#contact",
                "XPATH": "//a[@id='contact']",
                "controlType": "a",
                "value": None
            }
        elif element == "Navigation Menu Maps button":
            a = {
                "number": 12,
                "description": "Navigation Menu (header) - Maps button",
                "ID": "maps",
                "class": None,
                "CSS": "#maps",
                "XPATH": "//a[@id='maps']",
                "controlType": "a",
                "value": None
            }
        elif element == "Navigation Menu About button":
            a = {
                "number": 13,
                "description": "Navigation Menu (header) - About button",
                "ID": "about",
                "class": None,
                "CSS": "#about",
                "XPATH": "//a[@id='about']",
                "controlType": "a",
                "value": None
            }
        return a[neededValue]