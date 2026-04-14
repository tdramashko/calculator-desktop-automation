*** Settings ***
Documentation    Accessibility checks for Windows Calculator controls and keyboard workflows.
Resource    ../../resources/calculator_keywords.resource
Test Setup    Open Calculator
Test Teardown    Close Calculator
Test Tags    ui    accessibility    a11y    calculator

*** Variables ***
@{IMPORTANT_CONTROLS}    id:TogglePaneButton    id:CalculatorResults    id:clearButton    id:num0Button    id:num1Button

*** Test Cases ***
Important Controls Should Expose Accessible Names
    [Documentation]    Validates that key controls provide non-empty accessible names for assistive technologies.
    [Tags]    names    screenreader
    FOR    ${locator}    IN    @{IMPORTANT_CONTROLS}
        Control Should Expose Accessible Name    ${locator}
    END

Important Controls Should Expose Automation Ids
    [Documentation]    Validates that key controls expose automation IDs for robust accessibility tooling.
    [Tags]    automation
    FOR    ${locator}    IN    @{IMPORTANT_CONTROLS}
        Control Should Expose Automation Id    ${locator}
    END

Keyboard Only Calculation Should Work
    [Documentation]    Validates calculator use via keyboard-only input.
    [Tags]    keyboard    usability
    Press Keys    {Esc}
    Enter Expression    12+8=
    Display Should Include    20

Keyboard Shortcut Should Clear Current Input
    [Documentation]    Validates ESC key clears in-progress input.
    [Tags]    keyboard    usability
    Enter Expression    123
    Press Keys    {Esc}
    Display Should Include    0
