# V21 — Craftsmanship verification

Chromium via Playwright, external network blocked. V20 and V21 captured at 390 × 844, 768 × 1024 and 1280 × 800. V21 app JavaScript is byte-identical to V20, every existing asset is unchanged, and the embedded application matches app.html exactly. Previous reports are historical.

**93 checks passed across three runs** (78 edge-case checks, eight normal-motion checks, seven comparison checks including three V20 baseline fits and a no-error assertion). No observed page errors in any of the three successful runs. These are targeted smoke checks, not a full production audit.

- Comparison: matched phone/tablet viewports and fully loaded content.
- Edge: repeated V20 suite, including 18 data/device/language/text-scale fit combinations.
- Normal motion: launch, deck, navigation, rotation and large-text dock.
- No real font rendering, native touch, native-language review, backend or screen-reader validation. Large content treatment remains scenario-specific; landscape header retains the actual V20 stacked headline/search layout.

## Raw test output

### test
```text
PASS v20 390 fit
PASS v20 768 fit
PASS v20 1280 fit
PASS v21 390 fit
PASS v21 768 fit
PASS v21 1280 fit
PASS no capture errors
7 passed
```

### motion
```text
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

### edge
```text
PASS 390 x 844 default
PASS initial offer
PASS long selected
PASS full long title
PASS long phone fit
PASS reader full title
PASS missing-pay selected
PASS spot missing pay
PASS two unknown salary listings
PASS no invented unit
PASS identity selected
PASS initial fallback
PASS private employer
PASS no private photo
PASS no-recommendations selected
PASS no recommendation cards
PASS helpful empty
PASS latest jobs still available
PASS explore still available
PASS empty selected
PASS no spotlight
PASS empty marketplace home
PASS empty marketplace explore
PASS no circular clear CTA
PASS expired selected
PASS expired offer absent
PASS expired job absent home
PASS expired job absent explore
PASS expired saved remains
PASS expired reader explicit
PASS new selected
PASS no fabricated activity
PASS new guidance
PASS busy selected
DECK COUNT '1 of 12' 12
PASS 12 deck items
PASS 15 updates
PASS home activity capped
PASS full list
PASS late entry works
PASS profile selected
PASS optional profile guidance
PASS completion dismisses guidance
PASS browsing available
PASS occupation preference retained
PASS offline selected
PASS cache retained
PASS retry succeeds
PASS offline-cold selected
PASS initial failure recovery
PASS cold retry succeeds
PASS long selected
PASS long compact en 100 fit
PASS long standard am 200 fit
PASS long tablet am 100 fit
PASS missing-pay selected
PASS missing-pay compact en 100 fit
PASS missing-pay standard am 200 fit
PASS missing-pay tablet am 100 fit
PASS identity selected
PASS identity compact en 100 fit
PASS identity standard am 200 fit
PASS identity tablet am 100 fit
PASS empty selected
PASS empty compact en 100 fit
PASS empty standard am 200 fit
PASS empty tablet am 100 fit
PASS busy selected
PASS busy compact en 100 fit
PASS busy standard am 200 fit
PASS busy tablet am 100 fit
PASS profile selected
PASS profile compact en 100 fit
PASS profile standard am 200 fit
PASS profile tablet am 100 fit
PASS standard selected
PASS standard restored
PASS baseline feed restored
PASS no JS errors
78 passed []
```

