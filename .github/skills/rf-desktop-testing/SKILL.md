---
name: rf-desktop-testing
description: "**WORKFLOW SKILL** — Write, fix, debug, or extend Robot Framework desktop UI tests for Windows Calculator (RPA.Windows / UIA). USE FOR: adding new test suites, fixing failing tests, debugging element-not-found errors, editing keywords in calculator_keywords.resource, running targeted test subsets to diagnose regressions. DO NOT USE FOR: web automation (use Selenium/Playwright skills instead), non-Robot languages."
---

# RF Desktop Testing — Windows Calculator

## Project Layout

```
tests/
  accessibility/   calculator_accessibility.robot   (4 tests)
  security/        calculator_edge_security.robot   (4 tests)
  smoke/           calculator_smoke.robot            (5 tests)
  ui/              calculator_menu_ui.robot          (6 tests)
                   calculator_window_responsive_ui.robot (4 tests)
resources/
  calculator_keywords.resource   ← shared keywords, edit here first
results/                         ← output.xml, log.html, report.html
```

## Run Commands

### Full suite
```powershell
c:/python314/python.exe -m robot -d results tests
```

### Single suite (debug targeted)
```powershell
c:/python314/python.exe -m robot -d results tests/smoke
c:/python314/python.exe -m robot -d results tests/ui
c:/python314/python.exe -m robot -d results tests/accessibility
c:/python314/python.exe -m robot -d results tests/security
```

### Single file
```powershell
c:/python314/python.exe -m robot -d results tests/ui/calculator_menu_ui.robot
```

### Single test by name
```powershell
c:/python314/python.exe -m robot -d results -t "Mode Switching Stress Should Recover To Standard" tests
```

### Suite filter (suite name substring)
```powershell
c:/python314/python.exe -m robot -d results -s "Calculator Menu Ui" tests
```

## Debugging Workflow

1. **Identify which suite changed** — only run that suite first.
2. **Run the single failing test** with `-t "Test Name"` to iterate fast.
3. **Check `results/log.html`** for the full keyword trace and error.
4. **Common errors and fixes:**

| Error | Cause | Fix |
|---|---|---|
| `ElementNotFound: id:Standard` | UWP animation not done | Add `Wait Until Keyword Succeeds 5s 300ms Get Element id:${mode_id}` before `Click` |
| `ElementNotFound: id:TogglePaneButton` | App not ready | Increase `Sleep` after `Windows Run` or use `Wait Until Keyword Succeeds` |
| `Should Be False` keyword error | RF built-in doesn't exist | Use `IF` block with `Get Attribute` instead |
| Menu state drift (opens/closes wrongly) | Toggle-based logic | Use Name attribute check: `'Close' in $name` → menu is open |

## Key AutomationIds (from UIA element tree)

| Element | AutomationId | Notes |
|---|---|---|
| Nav pane button | `TogglePaneButton` | Name="Open Navigation" (closed) / "Close Navigation" (open) |
| Display | `CalculatorResults` | Name attribute contains display text |
| Clear button | `clearButton` | |
| Standard mode | `Standard` | ListItem in nav pane |
| Scientific mode | `Scientific` | |
| Programmer mode | `Programmer` | |
| Date Calculation | `Date` | NOT "Date Calculation" |
| Currency converter | `Currency` | |
| Volume converter | `Volume` | |
| Length converter | `Length` | |
| Temperature converter | `Temperature` | |

## Core Design Principles

- **Use AutomationIds directly** — `id:Standard`, `id:TogglePaneButton`, etc. Never use depth/type/regex unless no AutomationId exists.
- **Menu state detection** — read `Name` attribute of `TogglePaneButton`; `'Close' in $name` means menu is open.
- **Navigation menu reliability** — always call `Ensure Navigation Menu Closed` before opening. After `Click id:TogglePaneButton`, use `Sleep 0.5` for UWP animation.
- **Mode switching reliability** — use `Wait Until Keyword Succeeds 5s 300ms Get Element id:${mode_id}` before clicking a mode item.
- **Keep keywords simple** — no fallback chains, no `Run Keyword And Ignore Error` for navigation logic, no complex regex locators.
- **Suite setup** — each suite uses `Open Calculator` which: launches → waits → switches to Standard → resets. Teardown uses `Close Calculator`.

## Keyword Reference (calculator_keywords.resource)

```robot
Open Calculator              # fresh launch, waits for ready, sets Standard mode
Focus Calculator Window      # Control Window name:Calculator timeout=3
Ensure Navigation Menu Closed
Open Navigation Menu
Select Calculator Mode  ${mode_id}   # e.g. Standard, Date, Currency
All Modes Should Exist In Menu  @{mode_ids}
Reset Calculator             # clicks clearButton
Enter Expression  ${expr}   # Send Keys
Read Calculator Display      # returns Name attr of CalculatorResults
Display Should Include  ${expected}
Maximize/Restore/Minimize And Restore Calculator Window
Calculator Should Work In Current Window State  ${expression}  ${expected}
Close Calculator
```

## Adding a New Test

1. Identify which existing suite it belongs to, or create a new `.robot` file in the right folder.
2. Reuse keywords from `calculator_keywords.resource` — add new shared keywords there, not inline.
3. Use `Open Calculator` in `Suite Setup` and `Close Calculator` in `Suite Teardown`.
4. Run just the new file to validate before running the full suite.
5. Mode IDs must match AutomationIds exactly (see table above).
