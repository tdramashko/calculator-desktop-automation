# Calculator Coverage Matrix

Use this document to track feature coverage as the suite grows.

| Area | Scenario | Automated | Status | Notes |
|---|---|---|---|---|
| Launch | App opens and is controllable | Yes | Done | `Addition Should Work` verifies setup path. |
| Menu | Navigation menu button is accessible | Yes | Done | `Navigation Menu Should Be Accessible` |
| Menu | Core modes are listed (Standard/Scientific/Programmer/Date) | Yes | Done | `Navigation Menu Should List Core Calculator Modes` |
| Menu | Core modes can be selected | Yes | Done | `Navigation Menu Should Allow Switching Core Modes` |
| Conversion | Converter categories are listed in menu | Yes | Done | `Navigation Menu Should List Converter Modes` |
| Conversion | Converter categories can be selected | Yes | Done | `Navigation Menu Should Allow Switching Converter Modes` |
| Conversion | Length converter mode is reachable and recoverable | Yes | Done | `Length Converter Mode Should Be Reachable` |
| Window/Resolution | App works after maximize and restore | Yes | Done | `Calculator Should Work After Maximize And Restore` |
| Window/Resolution | App recovers after minimize and restore | Yes | Done | `Calculator Should Recover After Minimize Restore` |
| Window/Resolution | Restore/maximize transitions keep app usable across viewport states | Yes | Done | `Window State Transitions Should Keep App Usable` |
| Window/Resolution | Navigation/display remain available across state transitions | Yes | Done | `Navigation And Display Should Stay Available Across Window States` |
| Accessibility | Key controls expose accessible names | Yes | Done | `Important Controls Should Expose Accessible Names` |
| Accessibility | Key controls expose automation IDs | Yes | Done | `Important Controls Should Expose Automation Ids` |
| Accessibility | Keyboard-only calculation works | Yes | Done | `Keyboard Only Calculation Should Work` |
| Accessibility | ESC shortcut clears input | Yes | Done | `Keyboard Shortcut Should Clear Current Input` |
| Security | Divide-by-zero does not break session | Yes | Done | `Divide By Zero Should Not Break Session` |
| Security | Unexpected keyboard input does not break workflow | Yes | Done | `Unexpected Keyboard Characters Should Not Cause Failure` |
| Edge Case | Very long numeric input stays stable | Yes | Done | `Very Long Numeric Input Should Stay Stable` |
| Edge Case | Stress mode switching recovers to Standard | Yes | Done | `Mode Switching Stress Should Recover To Standard` |
| Basic Arithmetic | Addition | Yes | Done | `Addition Should Work` |
| Basic Arithmetic | Subtraction | Yes | Done | `Subtraction Should Work` |
| State Management | Clear button resets state | Yes | Done | `Clear Should Reset Display` |
| Usability | Keyboard backspace edits input | Yes | Done | `Keyboard Backspace Should Edit Input` |
| Usability | Escape clears current input | Yes | Done | `Escape Should Clear Current Input` |
| Basic Arithmetic | Multiplication | No | Planned | Add when smoke suite is stable. |
| Basic Arithmetic | Division | No | Planned | Add divide-by-zero handling test. |
| Precision | Decimal calculations | No | Planned | Include locale-specific decimal separator checks. |
| UX/Errors | Invalid operation feedback | No | Planned | Validate displayed messages. |

## How to Use

1. Add new scenarios before implementation.
2. Mark `Automated` as `Yes` when test is merged.
3. Keep `Status` aligned with CI results.
4. Add bug links in `Notes` when regressions are found.
