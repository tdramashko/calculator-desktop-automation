*** Settings ***
Documentation    Window resize and responsive behavior checks for Windows Calculator.
Resource    ../../resources/calculator_keywords.resource
Test Setup    Open Calculator
Test Teardown    Close Calculator
Test Tags    ui    calculator    window    resize    resolution    responsive

*** Test Cases ***
Calculator Should Work After Maximize And Restore
    [Documentation]    Validates functionality after maximize and restore transitions.
    [Tags]    window-state    resize
    Maximize Calculator Window
    Calculator Should Work In Current Window State    14+6=    20
    Restore Calculator Window
    Calculator Should Work In Current Window State    9+1=    10

Calculator Should Recover After Minimize Restore
    [Documentation]    Validates app remains usable after minimize and restore cycle.
    [Tags]    window-state    recovery
    Minimize And Restore Calculator Window
    Calculator Should Work In Current Window State    8*7=    56

Window State Transitions Should Keep App Usable
    [Documentation]    Validates restore/maximize transitions execute and app remains usable across viewport states.
    [Tags]    resize    resolution
    Restore Calculator Window
    ${restored_width}=    Capture Calculator Window Width
    Calculator Should Work In Current Window State    11+1=    12
    Maximize Calculator Window
    ${maximized_width}=    Capture Calculator Window Width
    Calculator Should Work In Current Window State    21-1=    20
    Log To Console    Restored width=${restored_width}, Maximized width=${maximized_width}
    Restore Calculator Window
    Calculator Should Work In Current Window State    3+2=    5

Navigation And Display Should Stay Available Across Window States
    [Documentation]    Validates key UI controls remain available after multiple state transitions.
    [Tags]    responsive    navigation
    Restore Calculator Window
    Navigation Menu Button Should Exist
    Maximize Calculator Window
    Navigation Menu Button Should Exist
    Minimize And Restore Calculator Window
    Navigation Menu Button Should Exist
    Display Should Not Be Empty
