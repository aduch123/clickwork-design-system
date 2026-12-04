# ClickWork Worker Home V22 — Regression & Quality Assurance

Open `index.html` directly for the default standard-phone preview, device and scenario controls. `app.html` is the standalone application. V21 design is preserved; two recruitment bugs are corrected.

- `REGRESSION-REPORT.md`: current verification evidence and run instructions.
- `BUG-REGISTER.md`: reproduced defects and fixes.
- `ACCEPTANCE-CHECKLIST.md`: manual acceptance steps.
- `DESIGN-REGISTER.md`: canonical design decisions.
- `qa/`: reusable scripts, logs, and matched V21/V22 captures.

Earlier reports and previews are historical. Mock data and simulated networking only.

# ClickWork Worker Home V21 — Craftsmanship Edition

Extract and open `index.html`. Default 390 × 844. Phone icon: device, orientation, language and text scale. Layers icon: data scenarios and network simulation. `app.html` is the standalone editable application.

V21 is a restrained visual polish pass on the approved V20 implementation, not a new design. Compare `previews/v21-home-comparison.png` and `previews/v21-feed-comparison.png`. See `CRAFTSMANSHIP-TESTS.md` and `DESIGN-REGISTER.md`. All application JavaScript and assets are unchanged. Full regression and native verification remain pending.

# ClickWork Worker Home V20 — Edge-case & Resilience Lab

Extract and open `index.html` directly. Default: 390 × 844. The phone icon changes device, orientation, language and text scale. The new stacked-layers icon beneath it opens Data scenarios and Connection. Both controls sit outside the application. Escape closes either menu.

Choose a scenario to replace the demo dataset and reset the mock worker session (including saved jobs, recruitment responses, profile preference, search, and navigation). Device, orientation, language and text size are retained. Choose Standard mixed data to restore the original Home. In offline scenarios, change Connection to Connected and press Retry inside the app, without switching scenarios. The standalone app.html remains the editable application source; the scenario controller is in index.html. The embedded JSON must match app.html after edits.

## Scenarios
- Standard mixed data: V19 default.
- Long content: a long job title and metadata; spotlight title capped at three lines (four for larger text), complete title in Reader.
- Undisclosed compensation: explicit label rather than zero or fabricated pay.
- Missing & private identities: company initials, anonymous employer with lock, individual initials.
- No personalized matches: For you empty, Latest and Explore remain populated.
- Empty marketplace: no open jobs or spotlight items, refresh guidance.
- Expired saved vacancy & offer: job excluded from discovery, saved details remain accessible and clearly closed; expired offer excluded from the deck.
- New worker: no fabricated activity; guidance to Explore.
- Busy recruitment queue: 12 ranked items and 15 activity entries; Home shows 3 rows and a route to the full list.
- Incomplete profile: optional occupation entry; the preference is retained in the mock session and visible in Profile. No real recommendation engine runs.
- Offline cached Home / first launch: existing content versus cold-start error, retry after reconnection.

All data, cache, deadlines and network conditions are simulations. No production code changed. Some new mock job names and secondary messages remain English; translations need native review. Long-title styling is scenario-scoped for this prototype; production should apply it based on actual content length. Previous test reports are historical. See EDGE-CASE-TESTS.md for this release.

---

## Previous release notes (historical)

# ClickWork Worker Home V19 — English & Amharic

Open `index.html` directly in a browser. It defaults to 390 × 844. Use the phone icon at the upper right → App language to select English or አማርኛ, or use Profile → Language within the application. Device/orientation and text scaling settings remain independent. `app.html` is the standalone app.

V19 adds a reversible presentation-level localization layer on top of V18. Existing Flutter ARB translations are reused for exact matching strings; `assets/localization-am.json` records 282 custom/overridden entries. Demo jobs are searchable in either language. No reload is needed when switching language; state is session-local. English is default on a fresh launch. English source strings and stable action keys remain the canonical mock data. User query input is not translated. Gregorian calendar dates and the existing EAT/AM-PM time convention are retained; month and weekday names are localized. No Ethiopian-calendar or local-clock conversion is attempted. Noto Sans Ethiopic/Abyssinica SIL are font preferences, not bundled fonts.

Scope: Home and its supporting prototype flows. Some diagnostic strings, composed messages, names and shared mock text may remain English. Native translation review, real device/font verification, production localization and screen-reader testing remain necessary. See `LOCALIZATION-TESTS.md`. Prior test reports and preview images are historical checkpoints, not new V19 tests.

## V18 baseline notes (historical)

# ClickWork Worker Home V18 — device preview and accessibility refinement

## Run
Extract the ZIP and open `index.html` in Firefox or Chromium. The standard phone (390 × 844 CSS pixels) is the default. The small phone icon at the top-right opens device presets, portrait/landscape and text size. The preview automatically scales down to fit the available desktop window; the app's logical viewport remains at the selected resolution. Select Fit current window to use the available preview stage. Device changes do not reload the app. Escape or the icon closes the menu.

`index.html` is self-contained, including the application and logo assets. `app.html` is the standalone application without the preview shell; it is the editable source. If modifying app.html, regenerate the embedded source in index.html (replace the JSON string in #cw-app-source, escaping < as \u003c). Optional Google Fonts still require a connection.

## Review
- Open normally for the approved 3.2-second Connection splash. Profile → Replay splash animation.
- Save a listing, select another destination, then switch devices or orientation. State is session-local and should survive resizing.
- Select 125%, 150% or 200% in Text size to test enlarged text separately from viewport resizing.
- Use Tab and Shift+Tab, Enter and Escape. A skip link leads to recommendations on Home. Native dialogs now receive a title and initial heading focus. Screen readers and actual OS scaling need physical verification.
- For slow/offline simulation, use Profile → Preview connection & refresh.
- Other destinations remain supporting previews. No production code changes. V17 test reports are historical. See ACCESSIBILITY-PREVIEW-TESTS.md for this release.
