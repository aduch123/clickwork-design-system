# V22 — Regression and Quality Assurance

**Status:** release candidate for Worker Home prototype approval, not production sign-off.

Baseline: V21 app source, copied unchanged into `qa/reference/v21-app.html`. Tested using Chromium and Playwright, simulated device dimensions, local HTML injection, blocked external requests. The eight completed suites logged 237 passing assertions; a ninth splash suite logged all 17 passing assertions and wrote its report, but the command timed out during shutdown. Total 254 observed passing assertions, not 254 independently validated production requirements. No JavaScript page errors were reported in the final runs. Prior version reports are historical, not fresh results.

| Suite | Passed assertions | Status |
|---|---:|---|
| edge | 78 | Completed |
| locale | 26 | Completed |
| device | 47 | Completed |
| journeys | 25 | Completed |
| recruitment | 28 | Completed |
| gestures | 10 | Completed |
| motion | 8 | Completed |
| visual | 15 | Completed |
| splash | 17 | All assertions logged; shutdown timeout |

## Visual comparison

12 exact pixel comparisons between V21 and V22 (Home, Agenda, feed; 320×568, 390×844, 768×1024, 1280×800) passed. CSS blocks are byte-identical, the embedded source equals app.html, and all five files in assets match V21 by SHA-256. Comparison is limited to standard English mock data with the same browser and fallback fonts; it is not cross-device rendering certification. Captures are in `qa/logs/visual/`.

## Bug resolution

See `BUG-REGISTER.md`. Both observed defects were in the recruitment state update path; the new suite reproduced six failing assertions before the fix and passed 28 afterward. The invitation identifier in one baseline assertion was also corrected from `invite-1` to `invitation-1` for the final run. No visible Home restyling.

## Reproduce

From the extracted directory, create a Python environment and run:

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r qa/requirements.txt
python -m playwright install chromium
python qa/run.py
```

If using installed Chromium, set `CHROMIUM_PATH=/usr/bin/chromium`. The runner selects an installed browser if available and otherwise uses Playwright Chromium. Raw logs and screenshot comparisons are preserved in `qa/logs`. It returns nonzero if any suite fails or times out. The runner orchestration is provided for reuse; the recorded tests were run directly, not via this new wrapper. No server is needed for the prototype. Standalone scripts use Chromium and block external resources. Results can vary with browser, fonts, timing and system.

## Outstanding gates

- Firefox is not installed in the test environment; no cross-browser claim. Real browser font rendering is not verified.
- No actual mobile touch, screen-reader, native keyboard, insets, battery/frame-rate or Flutter performance testing. The gesture suite used mouse/pointer events. Accessibility is partial, not WCAG certification.
- Native Amharic review and complete secondary string coverage remain open. Long-content presentation remains scenario-specific; production must make it content-driven.
- Data, network and recruitment decisions are simulated locally. Backend contracts, authorization, persistence and failure handling need implementation and separate tests.
- Supporting destinations are previews, not finalized designs. No production repository changes.
- Final user acceptance is pending. See `ACCEPTANCE-CHECKLIST.md`.
