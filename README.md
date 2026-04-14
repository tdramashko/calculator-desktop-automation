# Desktop App Test Pet Project (Robot Framework)

This project is a starter for Windows desktop UI testing with Robot Framework using the built-in Windows Calculator app.

## Tech Stack

- Robot Framework
- RPA.Windows (`rpaframework-windows`)

## Project Structure

- `tests/smoke/calculator_smoke.robot`: smoke and core usability checks
- `tests/ui/calculator_menu_ui.robot`: menu and UI mode navigation checks
- `tests/ui/calculator_window_responsive_ui.robot`: resize and window responsiveness checks
- `tests/accessibility/calculator_accessibility.robot`: accessibility and keyboard-only checks
- `tests/security/calculator_edge_security.robot`: edge cases and security-oriented stability checks
- `resources/calculator_keywords.resource`: reusable desktop keywords
- `docs/coverage-matrix.md`: manual coverage tracking
- `requirements.txt`: Python dependencies

## Prerequisites

- Windows 10/11
- Python 3.10+
- Calculator app available as `calc.exe`

## Setup

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

## Run Tests

```powershell
robot -d results tests
```

Run only smoke suite:

```powershell
robot -d results tests/smoke
```

Run only UI suite:

```powershell
robot -d results tests/ui
```

Run only window/resolution checks:

```powershell
robot -d results tests/ui/calculator_window_responsive_ui.robot
```

Run only accessibility suite:

```powershell
robot -d results tests/accessibility
```

Run only security/edge suite:

```powershell
robot -d results tests/security
```

Run by tags:

```powershell
robot -d results -i smoke tests
robot -d results -i ui tests
robot -d results -i menu tests
robot -d results -i resize tests
robot -d results -i resolution tests
robot -d results -i accessibility tests
robot -d results -i security tests
robot -d results -i edge tests
```

Reports are generated in `results/`:

- `results/log.html`
- `results/report.html`
- `results/output.xml`

## Notes for Desktop Test Stability

- Keep Windows display scale at 100% when possible.
- Avoid using keyboard/mouse while tests are running.
- If locators fail on your machine, inspect controls and update locators in `resources/calculator_keywords.resource`.
- Calculator UI labels can differ by OS language, but IDs are usually stable.

## Next Coverage Ideas

1. Add multiplication and division scenarios.
2. Add decimal and large-number scenarios.
3. Add a test for divide-by-zero message.
4. Integrate execution into CI for nightly smoke runs.
