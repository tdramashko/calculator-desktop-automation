*** Settings ***
Library    RPA.Windows
Library    BuiltIn

*** Keywords ***
Open Calculator
    Windows Run    calc.exe
    Sleep    2
    Control Window    name:Calculator    timeout=5
    Wait Until Keyword Succeeds    5s    500ms    Get Element    id:TogglePaneButton
    Select Calculator Mode    Standard
    Reset Calculator

Focus Calculator Window
    Control Window    name:Calculator    timeout=3

Ensure Navigation Menu Closed
    ${name}=    Get Attribute    id:TogglePaneButton    Name
    IF    'Close' in $name
        Click    id:TogglePaneButton
        Sleep    0.4
    END

Open Navigation Menu
    Ensure Navigation Menu Closed
    Click    id:TogglePaneButton
    Sleep    0.5

Select Calculator Mode
    [Arguments]    ${mode_id}
    Open Navigation Menu
    Wait Until Keyword Succeeds    5s    300ms    Get Element    id:${mode_id}
    Click    id:${mode_id}
    Sleep    0.5
    Focus Calculator Window

All Modes Should Exist In Menu
    [Arguments]    @{mode_ids}
    Open Navigation Menu
    FOR    ${mode_id}    IN    @{mode_ids}
        Get Element    id:${mode_id}
    END
    Ensure Navigation Menu Closed

Navigation Menu Button Should Exist
    Get Element    id:TogglePaneButton

Reset Calculator
    Click    id:clearButton

Enter Expression
    [Arguments]    ${expression}
    Send Keys    keys=${expression}

Press Keys
    [Arguments]    ${keys}
    Send Keys    keys=${keys}

Read Calculator Display
    ${result}=    Get Attribute    id:CalculatorResults    Name
    RETURN    ${result}

Display Should Include
    [Arguments]    ${expected}
    ${display}=    Read Calculator Display
    Should Contain    ${display}    ${expected}

Display Should Not Be Empty
    ${display}=    Read Calculator Display
    Should Not Be Empty    ${display}

Calculator Should Be Responsive
    Focus Calculator Window
    Navigation Menu Button Should Exist

Maximize Calculator Window
    Maximize Window
    Focus Calculator Window

Restore Calculator Window
    Restore Window
    Focus Calculator Window

Minimize And Restore Calculator Window
    Minimize Window
    Restore Window
    Focus Calculator Window

Calculator Should Work In Current Window State
    [Arguments]    ${expression}    ${expected}
    Reset Calculator
    Enter Expression    ${expression}
    Display Should Include    ${expected}
    Calculator Should Be Responsive

Capture Calculator Window Width
    ${window}=    Get Element    name:Calculator and type:Window
    ${width}=    Set Variable    ${window.width}
    RETURN    ${width}

Element Attribute Should Not Be Empty
    [Arguments]    ${locator}    ${attribute}
    ${value}=    Get Attribute    ${locator}    ${attribute}
    Should Not Be Empty    ${value}

Control Should Expose Accessible Name
    [Arguments]    ${locator}
    Element Attribute Should Not Be Empty    ${locator}    Name

Control Should Expose Automation Id
    [Arguments]    ${locator}
    Element Attribute Should Not Be Empty    ${locator}    AutomationId

Close Calculator
    Run Keyword And Ignore Error    Close Current Window
