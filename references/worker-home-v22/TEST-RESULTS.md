# Chromium smoke test

- PASS: brand asset loaded
- PASS: canonical startup
- PASS: font declarations
- PASS: section order
- PASS: long press
- PASS: save
- PASS: share text
- PASS: sample report
- PASS: recommendation preference
- PASS: hide
- PASS: restore
- PASS: body tap reader
- PASS: visible menu
- PASS: deck swipe
- PASS: Direct Explore
- PASS: Reader from Explore
- PASS: Explore remains active
- PASS: scroll restoration
- PASS: offline cached retry
- PASS: retry
- PASS: overflow 320
- PASS: overflow 360
- PASS: overflow 390
- PASS: overflow 430
- PASS: overflow 768
- PASS: no JS errors

Direct HTML injection with embedded PNG asset, reduced-motion enabled, external font requests blocked. Real-device, normal-motion visual regression, full accessibility, localization and backend integration remain pending.

## Additional brand checks

- PASS: Startup logo renders with animation enabled
- PASS: Header wordmark and workspace controls do not overlap at five widths
- PASS: Refresh logo renders

Direct file and routed URL navigation were blocked by the browser environment; self-contained HTML injection was used for the tests.
