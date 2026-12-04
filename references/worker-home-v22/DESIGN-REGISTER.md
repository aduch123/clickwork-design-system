# ClickWork Worker Home — canonical design register

Status: approved design choices consolidated through V21; V22 regression release candidate, complete-screen final approval and production QA pending. `index.html` is the exact executable source of truth. Preserve approved components and compare against this version before merging future changes. The earlier Gesture & Touch Lab remains unchanged.

## 1. Visual identity (locked)

Modern Organic, with Digital Craft typography. The approved palette is petrol #052F31, jade #105653, mint #A6E8C8, ivory #F5F3EC and amber #EFB84D. Supporting tokens in the source: ink #142B2A, muted #536C65, line #D8DDD3, white #FFFEFA, soft #E7EFE6, gold #F3E8D1. The employment offer uses mint for its label, action and response text, consistent with other spotlight states. Amber remains a limited graphic accent.

### Brand integration (V15)

The regenerated interlocking people symbol is normalized to the approved palette: jade #105653, petrol #052F31, mint #A6E8C8 and amber #EFB84D. `assets/clickwork-symbol.png` is the standalone transparent RGBA asset; no text baked into it. The integrated header uses the symbol on the left and live ClickWork text in Space Grotesk. Loading uses the same mark on a small ivory tile for contrast on petrol, with a gentle scale animation; the refresh indicator uses the same mark without the tile. Reduced motion disables these animations. The original repository brand files remain untouched. Full responsive/accessibility refinement and authentication/app-launcher integration are separate pending steps.

### Typography (CSS px; Flutter logical-unit translation must be tested)

| Role | Family | Size | Weight | Tracking |
|---|---|---:|---:|---|
| Hero headline | Space Grotesk | 33 | 700 | -0.035em |
| Section heading | Space Grotesk | 21 | 650 | -0.025em |
| Spotlight title | Space Grotesk | 29 | 650 | See source selector |
| Job title | DM Sans | 19 | 650 | See source selector |
| Pay | Space Grotesk | 25 | 700 | -0.02em |

Hero line height 1.07. Supporting text and controls use DM Sans. Fonts fall back to Noto Sans Ethiopic, Inter, Arial and sans-serif. Narrow-viewport typography overrides in the source are part of the specification; do not replace them with a new global font rule. Actual online font loading and Amharic pairing remain unverified. No font files are bundled.

## 2. Home composition (locked)

Order: revised brand/workspace/notification header; greeting and location on one row; headline on its own line; search; original Sculptural spotlight as a mixed-state deck; two-column Open Glyphs discovery; two-column intent filters (Nearby, New this week, Remote, Work today); Agenda activity; recommendation feed with For you / Latest; persistent Floating Pill navigation.

- Spotlight: retain approved shape, ribbon artwork, hierarchy and mint accents. No automatic movement. Support mixed kinds concurrently. Keep selected card by stable ID across re-ranking, Reader and navigation; remove ineligible items. Empty state when none eligible. Agenda uses a compact interview row when the interview is represented in the deck; no duplicate large card.
- Glyphs: retain the existing SVG artwork, including the smaller centered daily lightning bolt with thin stroke. Discovery routes into Explore, not a second feed on Home.
- Listings: unified Organic Fold for all regular, daily, project and recurring vacancies; keep employer logo/photo/initial fallback, privacy-hidden identity if required, title, location/work mode, compensation, relevant schedule/deadline, relevance and save/action controls. Never invent a logo, salary or match score. The approved HTML and CSS are the precise geometry reference, not a screenshot reconstruction.
- Activity: Agenda above recommendations. Contextual Sheet for quick details/actions; Recruitment Journey for full progress and employment terms. Pending rescheduling leaves existing appointment intact until confirmed. Offer/invitation resolutions update recruitment and deck state.
- Bottom dock: Floating Pill with the approved proportions, iconography and accessible labels. Preserve active destination, independent scroll positions and search draft.

## 3. Interaction register (locked)

| Area | Decision |
|---|---|
| Job inspection | Focus Reader; restore origin and scroll position |
| Scrolling | Fluid Canvas + contextual sticky For you / Latest; no permanent Home top bar |
| Navigation | Directional Slide for content + Anchored Morph for active pill; preserve state |
| Spotlight | Stacked Opportunities + Contextual Morph, manual swipe with button alternatives |
| Discovery | Direct Explore with relevant filter applied |
| Activity | Contextual Sheet + Recruitment Journey |
| Loading | Branded arrival, structural skeletons and progressive data reveal; keep cached content on refresh failure; retry; cold-launch brand sequence is intentionally 3.2 s; no artificial delay for refresh or section data |
| Gestures | Essential gestures + deliberate long press; no job-card swipe actions; pull-to-refresh; drag sheet handle; reselect active Home to scroll to top |

V14 implementation details: long press threshold 560ms, movement tolerance 12px; pointer card-body tap threshold 480ms / 10px; spotlight swipe >45px horizontal and 1.4:1 horizontal-to-vertical ratio; refresh threshold 84px. Reduced-motion alternative retained. These thresholds remain tunable after physical-device testing. Context actions accessible through More opportunity actions in Reader; no destructive or consequential action occurs on a gesture alone.

## 4. Spotlight ranking (provisional production policy)

Eligible active items with positive time remaining. Exclude locally hidden job items. Tier first: P0 interview within 6h or action-required offer/invitation within 12h; P1 other non-job actions required; P2 interviews; P3 other items. Within tier: urgency 35%, action 25%, employment impact 20%, relevance 15%, freshness 5%. Urgency and freshness currently use a 168-hour normalization window; sort descending score, then hours ascending, then stable ID. Reordering waits until a deck gesture ends; keep visible item by ID if still eligible. No artificial score shown to workers. Fixed demonstration clock, mock values and eligibility; production backend must own these rules and authoritative data.

## 5. V14 local preference actions

Save/unsave, share sample text (clipboard or manual copy), lower the rank of the corresponding job type in For you, hide with explicit confirmation, restore through Profile, report with reason and explicit submission. Hide excludes the listing from discovery and spotlight, but retains saved jobs. Latest is not demoted by the preference. All actions are session-local; no live links or reports, and no real recruitment requests. These specific mechanics are implementation decisions to review. Production persistence, recommendation feedback, reports, trust and authorization require backend integration.

## 6. Change protocol

1. Start from this exact canonical source, not an earlier lab. Preserve the previous version.
2. Separate approved baseline fixes from experiments. Ask for approval for consequential design changes.
3. Compare screenshots and computed styles at equivalent viewports, check behavior and state, and record any deviations.
4. Maintain this register and a test log with each revision. Never equate browser simulation with physical-device or production verification.

## 7. Still to do before final approval

Real Digital Craft font rendering, Amharic/localization, contrast and screen reader review, 200% text and display scaling, keyboard/safe-area behavior, actual touchscreen gesture testing, longer/missing content and zero/many data scenarios, complete normal-motion regression, final visual audit and Flutter/backend handoff. Other destinations are functional previews, not approved screen designs.

## V16 — The ClickWork Connection (approved choreography, visual implementation for review)

- Original V15 symbol preserved byte-for-byte. Three transparent color-separated raster layers are animation-only; the final mark is the exact V15 asset. Live wordmark remains Space Grotesk.
- Splash composition: full-bleed petrol, sculptural jade geometry, mint and amber lower ribbons, thin contour lines, an ivory organic stage with fine border, a compact top line and a small status caption. Proposed tagline: “Where people and opportunity meet.”
- Cold launch: 0–0.4s awakening; 0.4–1.3s figures approach; 1.3–1.9s mint crossover and wordmark reveal; 1.9–2.5s full identity held; 2.5–3.2s decorative layers dissolve and the actual logo and wordmark move into the measured Home header bounds.
- Reduced motion: static lockup for about 180ms, then structural loading if required. Slow network: data readiness simulated concurrently; unresolved sections keep skeletons after the handoff. Failure: complete brand introduction then show retry screen, with no exposure of unready Home. Refresh unchanged.
- Replay via Profile → Replay splash animation or existing connection simulation. Normal page reload replays the cold launch. `?ready=1` skips the initial splash. Native cold vs warm lifecycle and real loading synchronization remain production tasks.
- The new splash is the only intended visible design change; header, Spotlight, discovery, Agenda, Organic Fold, navigation and approved interactions are not restyled.

## V17 — Adaptive layout (proposed for approval)

- Below 360 CSS px: compact spacing, wrapping welcome row and smaller mark; standard 360–430 px retains V16 geometry.
- 431–719 px: fluid single-column content capped at 600 px, with larger discovery controls.
- 720 px and above: two-zone Home (Spotlight left, Discovery right), Agenda spanning both zones above recommendations; two-column feed. At 1050 px and above, three-column feed. Content capped at 1240 px, application at 1440 px.
- Landscape at 960 px and above: headline and search share a row; three-column activity strip. Short landscape views compact the dock, retain scrolling and reduce splash stage dimensions.
- Tablet navigation keeps the same floating pill, displaying all destination labels. Contextual sheets are bounded to 560 px; full-screen Reader/Journey have an approximately 740 px readable content column.
- Splash choreography, duration and logo are unchanged; only the abstract background SVG is adapted to fill the wider canvas.
- Safe-area support and VisualViewport-based keyboard accommodation are added; actual device insets and keyboard behavior are not yet verified. No physical touch testing, font availability verification or accessibility/large-text sign-off.
- Supporting destinations remain previews. No production files changed. Breakpoints are proposals pending user approval.

## V18 — Device preview and accessibility refinement
- Approved V17 responsive layout is the baseline. Preview-only controls live outside the simulated app. Default 390 × 844; compact, large, expanded, tablet, large tablet and current-window presets; portrait/landscape; proportional fit to browser stage. One iframe preserves the running session across resizing.
- Retain 100% Digital Craft type sizes; pixel font declarations converted to relative rem units where applicable. Test scales 125/150/200%. Enlarged text allows wrapping, simplified discovery columns and compact nav, with reduced spotlight decoration for contrast.
- Keyboard focus indicators, skip link, heading-based dialog names and focus, decorative SVG hiding, accessible loading status, targeted 44px minimum controls. Existing reduced-motion policy retained.
- Provisional accessibility refinement, not a compliance certification; real screen readers, system text scaling, comprehensive contrast/target audit, native keyboards and physical devices remain outstanding.
- Wrapper source is generated from app.html; preserve both together.


## V19 — Localization (proposed for review)

- English default, Amharic selectable from preview menu or Profile; update document language and visible/accessibility strings without restarting the app.
- Preserve Latin ClickWork wordmark and mock employer names. Use Ethiopic font stack and locale-specific line-height/spacing; English Digital Craft unchanged.
- Currency display uses ብር in Amharic, retains identical amounts and compensation periods. Gregorian dates/EAT retained; no Ethiopian calendar conversion.
- Stable English identifiers underpin navigation, saved jobs, scenario and recruitment data. Search indexes English and translated mock titles/metadata.
- Translation lookup is prototype presentation logic, not a production i18n architecture. Flutter implementation should use ARB keys, ICU plurals and reviewed locale-specific formats. Native language and real-device review outstanding.


## V20 — Proposed exceptional-data rules (pending review)

- Maintain original V19 standard state, logo, splash, Organic Fold, priority deck and all approved interactions.
- Unknown salary is a labeled unknown, never zero; do not attach a currency/unit when no amount is provided.
- Employer identity distinguishes missing logo from intentionally private identity; use initials or lock respectively.
- Long titles: limit spotlight preview to 3 lines (4 with increased text), allow full title in Reader and wrap feed title; implement as content-driven rules in production.
- Separate zero recommendations from zero marketplace inventory. Latest and Explore remain accessible in the first case.
- Expired vacancies are excluded from active discovery and spotlight but retain saved historical details. Expired offers leave active priority deck.
- New workers receive next-step guidance, not invented recruitment activity. Incomplete profiles are never blocked from browsing.
- High activity volume: cap Home at 3 rows, link to full queue. Large decks use numeric position instead of many dots (more than 7).
- Cached refresh failure must preserve content. Cold-start failure offers retry; external scenario control enables connection recovery in the demo.
- Device and scenario controls are test harness features, not production UI. Scenario switching resets mock session only, not device or localization settings.

## V21 — Craftsmanship (for approval)

- Preserve V20 app logic, asset bytes, responsive layouts, all interaction timings and approved 3.2-second splash. Only one additional CSS layer (`#v21-craft`).
- Shared outline `#CBD9CE`, divider `#D4DFD4`, utility icon `#41655D`, supporting text `#49665C`. Approved palette and Digital Craft font declarations remain unchanged.
- At 360–719px, discovery labels 13px, quick filters 12px, search 14px, employer name 13px, employer metadata 11px, listing details/relevance and Agenda metadata 12px, spotlight action copy 12px (at 100% text size). Relative rem units preserve text scaling.
- Organic Fold receives fine inset edge and restrained two-layer shadow; compartment fold remains, with slightly lower decoration opacity. Sculptural spotlight receives fine inset edge; deck count spacing and numeric alignment improved. Retain all existing corner radii and glyph artwork.
- Search focus gets a jade border and subtle halo. Job-card action strokes 1.8, discovery arrows 15px, minor utility color consistency. Only existing button feedback easing refined; reduced-motion preferences retained.
- Full regression and final sign-off remain outstanding.

## V22 — Regression release candidate

- V21 visual craftsmanship approved. V22 preserves CSS, logo, splash, all assets, and component geometry.
- Fix accessible heading and focus after recruitment state updates; use the existing dialog presentation routine.
- Withdrawing an interview reschedule request restores previous confirmed attendance where applicable; original appointment remains unchanged.
- Device preview defaults to 390 × 844; device and scenario controls retained.
- Canonical source `app.html` with embedded copy in `index.html`; `qa/reference/v21-app.html` is historical comparison only.
- See REGRESSION-REPORT.md for observed results and limitations; final user acceptance and production-specific verification pending.
