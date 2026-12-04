# V18 — preview and accessibility checks

55 automated assertions passed in headless Chromium using the actual self-contained HTML via set_content. The environment blocked direct file/HTTP navigation; external webfonts were blocked. The first run used reduced motion, the second normal motion. The selected viewport dimensions were confirmed inside the iframe. These are focused smoke checks, not an exhaustive accessibility audit or native device emulation.

## Reduced-motion checks
```
PASS default 390 × 844
PASS closed device menu
PASS bookmark selected
PASS dropdown keyboard focus
PASS compact portrait
PASS compact landscape
PASS compact no horizontal screen overflow
PASS standard portrait
PASS standard landscape
PASS standard no horizontal screen overflow
PASS large portrait
PASS large landscape
PASS large no horizontal screen overflow
PASS expanded portrait
PASS expanded landscape
PASS expanded no horizontal screen overflow
PASS tablet portrait
PASS tablet landscape
PASS tablet no horizontal screen overflow
PASS tablet-large portrait
PASS tablet-large landscape
PASS tablet-large no horizontal screen overflow
PASS Escape closes menu
PASS saved state persists
PASS window orientation disabled
PASS fit current window
PASS dialog named by content heading
PASS dialog heading focus
PASS standard 125% root text scaling
PASS standard 125% horizontal screen fit
PASS standard 125% navigation height
PASS standard 150% root text scaling
PASS standard 150% horizontal screen fit
PASS standard 150% navigation height
PASS standard 200% root text scaling
PASS standard 200% horizontal screen fit
PASS standard 200% navigation height
PASS compact 125% root text scaling
PASS compact 125% horizontal screen fit
PASS compact 125% navigation height
PASS compact 150% root text scaling
PASS compact 150% horizontal screen fit
PASS compact 150% navigation height
PASS compact 200% root text scaling
PASS compact 200% horizontal screen fit
PASS compact 200% navigation height
PASS no errors
47 passed; JS errors []
```

## Normal-motion checks
```
PASS normal splash present
PASS normal splash reaches Home
PASS manual spotlight advances
PASS Explore active
PASS Explore retained on rotation
PASS spotlight selection retained
PASS large-text dock compact
PASS no normal-motion JS errors
8 checks
```

Known limitations: simulated device dimensions and app data; physical touch, native keyboards, real screen readers, actual webfonts, complete contrast and target-size audits not verified. The preview scales to fit the browser window. No production repository changes.
