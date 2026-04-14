*** Settings ***
Documentation    Smoke tests for Windows Calculator core functionality.
Resource    ../../resources/calculator_keywords.resource
Test Setup    Open Calculator
Test Teardown    Close Calculator
Test Tags    smoke    calculator

*** Test Cases ***
Addition Should Work
    [Documentation]    Validates 96 + 4 = 100.
    [Tags]    arithmetic
    Reset Calculator
    Enter Expression    96+4=
    Display Should Include    100

Subtraction Should Work
    [Documentation]    Validates 85 - 17 = 68.
    [Tags]    arithmetic
    Reset Calculator
    Enter Expression    85-17=
    Display Should Include    68

Clear Should Reset Display
    [Documentation]    Validates clear button behavior.
    [Tags]    state
    Reset Calculator
    Enter Expression    9*9=
    Reset Calculator
    Display Should Include    0

Keyboard Backspace Should Edit Input
    [Documentation]    Validates keyboard usability with backspace correction.
    [Tags]    usability    keyboard
    Reset Calculator
    Enter Expression    123
    Press Keys    {BACK}
    Enter Expression    4=
    Display Should Include    124

Escape Should Clear Current Input
    [Documentation]    Validates ESC key clears calculator state.
    [Tags]    usability    keyboard
    Reset Calculator
    Enter Expression    77
    Press Keys    {Esc}
    Display Should Include    0
