# V20 verification

Chromium via Playwright, 1280 × 920 host, embedded self-contained index.html, external network blocked, reduced motion enabled. Final run: 78 passed checks, including 18 layout overflow checks combining six scenarios with compact English, standard Amharic at 200%, and tablet Amharic; no observed page errors. Initial runner had a non-unique screenshot locator; corrected. Busy items initially lacked active status, corrected and rerun. Long spotlight preview was visually refined after first screenshot. Tests verify simulated state and horizontal screen fit, not comprehensive accessibility or physical performance. Previous release reports are historical; full regression, actual webfonts, native touch, native-language review, real backend and production lifecycle remain pending. Reproduce with `python edge-test.py` in this directory (Playwright and /usr/bin/chromium required).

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
