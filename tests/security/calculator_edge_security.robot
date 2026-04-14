*** Settings ***
Documentation    Edge-case and security-oriented stability checks for Windows Calculator.
Resource    ../../resources/calculator_keywords.resource
Test Setup    Open Calculator
Test Teardown    Close Calculator
Test Tags    ui    calculator    security    edge

*** Variables ***
${LONG_DIGIT_INPUT}    12345678901234567890123456789012345678901234567890

*** Test Cases ***
Divide By Zero Should Not Break Session
    [Documentation]    Validates divide-by-zero handling does not crash the app and normal operations still work.
    [Tags]    security    robustness    recovery
    Reset Calculator
    Enter Expression    9/0=
    Display Should Not Be Empty
    Calculator Should Be Responsive
    Reset Calculator
    Enter Expression    8+2=
    Display Should Include    10

Very Long Numeric Input Should Stay Stable
    [Documentation]    Validates app stability when entering a very long numeric sequence.
    [Tags]    edge    input-validation    robustness
    Reset Calculator
    Enter Expression    ${LONG_DIGIT_INPUT}
    Enter Expression    +1=
    Display Should Not Be Empty
    Calculator Should Be Responsive

Unexpected Keyboard Characters Should Not Cause Failure
    [Documentation]    Validates unsupported keyboard characters do not break the app workflow.
    [Tags]    security    input-validation
    Reset Calculator
    Press Keys    abcXYZ!@#$%^&*()
    Calculator Should Be Responsive
    Reset Calculator
    Enter Expression    3+4=
    Display Should Include    7

Mode Switching Stress Should Recover To Standard
    [Documentation]    Validates repeated mode transitions keep app responsive and recoverable.
    [Tags]    edge    stress    recovery
    Select Calculator Mode    Scientific
    Select Calculator Mode    Programmer
    Select Calculator Mode    Date
    Select Calculator Mode    Length
    Select Calculator Mode    Standard
    Reset Calculator
    Enter Expression    6*7=
    Display Should Include    42
