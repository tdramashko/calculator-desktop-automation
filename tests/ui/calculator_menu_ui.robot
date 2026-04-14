*** Settings ***
Documentation    UI navigation tests for Windows Calculator menu and mode selection.
Resource    ../../resources/calculator_keywords.resource
Test Setup    Open Calculator
Test Teardown    Close Calculator
Test Tags    ui    calculator    menu

*** Variables ***
@{CORE_MODES}         Standard    Scientific    Programmer    Date
@{CONVERTER_MODES}    Currency    Volume    Length    Temperature

*** Test Cases ***
Navigation Menu Should Be Accessible
    [Documentation]    Validates the navigation menu button is present and clickable.
    [Tags]    navigation
    Navigation Menu Button Should Exist
    Open Navigation Menu
    Ensure Navigation Menu Closed

Navigation Menu Should List Core Calculator Modes
    [Documentation]    Validates menu contains Standard, Scientific, Programmer, and Date entries.
    [Tags]    modes
    All Modes Should Exist In Menu    @{CORE_MODES}

Navigation Menu Should Allow Switching Core Modes
    [Documentation]    Validates each core mode can be selected from the menu.
    [Tags]    modes    switching
    FOR    ${mode_id}    IN    @{CORE_MODES}
        Select Calculator Mode    ${mode_id}
    END

Navigation Menu Should List Converter Modes
    [Documentation]    Validates converter categories are present in the menu.
    [Tags]    conversion    converters    modes
    All Modes Should Exist In Menu    @{CONVERTER_MODES}

Navigation Menu Should Allow Switching Converter Modes
    [Documentation]    Validates each converter category can be selected from the menu.
    [Tags]    conversion    converters    switching
    FOR    ${mode_id}    IN    @{CONVERTER_MODES}
        Select Calculator Mode    ${mode_id}
    END

Length Converter Mode Should Be Reachable
    [Documentation]    Validates the app can switch to Length converter and return to Standard mode.
    [Tags]    conversion    converters    workflow    usability
    Select Calculator Mode    Length
    Navigation Menu Button Should Exist
    Select Calculator Mode    Standard
    Reset Calculator
    Display Should Include    0
