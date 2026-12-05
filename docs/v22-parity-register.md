# V22 to Flutter parity register

V22 app.html, index.html, assets and the QA suites are the authority. No new visual/behavioral design is authorized by migration. A source-port status means implemented for testing, not verified parity. Rendering, timing, and end-to-end acceptance must be measured independently. HTML captures used fallback fonts; compare the live reference and Flutter using the same approved fonts, viewport, text scale and scenario.

| Area | Exact reference | This checkpoint / remaining gap |
|---|---|---|
| Splash layout | app.html V16 stylesheet: organic 46/54/51/49% disc, inset 8px, orbit inset -10, stage 57cqw/230px/30dvh, separate landscape/tablet rules, grid-centered core -3dvh | Ported native stage, exact source sizing and artwork paths; compare rendered border/shadow, text bounds and stage across devices |
| Splash choreography | arc 1350ms, sweep 1650ms, thread 1700ms +80ms, disc 900ms +100ms, orbit 1200ms +200ms, left/right 1050ms +360/+460ms, bridge 650ms +1220ms, final mark at1880ms, name 570ms +1310ms, tagline 450ms +1480ms, footer 500ms +600ms, ticks 450ms at450/1100/1800ms | Independently timed; validate frame captures and asset loading |
| Splash handoff | depart 2500ms, 700ms cubic(.64,.04,.19,1), measured logo/name destination, intermediate 18% at35%, decoration fade 200ms, scene fade 14–82% | Measured header keys, animated flight; verify exact wordmark baseline and color/scale interpolation |
| Splash failure/loading | 3200ms normal minimum,180ms reduced, slow 4400ms, skeleton reveal at28/68/92%, failure veil without handoff, retry | Reduced splash static; full network states/skeletons/retry not yet ported |
| Header and Home | header(), home layout, V17–21 CSS; input, exact wordmark, location, filter | Geometry refined earlier; actual search draft and original header behavior, responsive bounds, typography comparison pending |
| Spotlight | art(), spotlight(), animateDeck(), gestures; 310ms cubic(.22,.8,.25,1) ±22px, .96, ±1.5deg, .55 opacity; height270ms; stable identity; non-looping | Directional enter and animated size ported; drag feedback/cancel, ranked data, expiry, pending rerank, actual focus and all copy remain |
| Dock/nav | switchNav(): outgoing/incoming ±100% 300ms; measured moving pill and icon positions 340ms; keep scroll and search | Directional slide ported; exact anchored pill and icon flight, destination states and repeat-tab scroll need verification |
| Actions | 160ms press to .97; save pop 300ms .82/1.17/1 | Save pop and round-arrow press ported; apply to remaining original targets, test long press and gestures |
| Reader/sheets | 280ms +25% reader, .25 opacity; sheet 300ms from100%; veil220ms; reverse210ms cubic(.4,0,1,1); drag72px | Entry timings/geometry ported; interactive drag, reverse close and original contents/focus restoration incomplete |
| Discovery | categoryArt, intent filters, direct Explore, original data and feedback .32s | SVG geometry ported previously, route feedback and complete filtering/query/clear states pending |
| Agenda/recruitment | updates(), full appointment in My Work, compact Home when deck has interview; status/history, confirmation, reschedule/withdraw | Existing partial local flows; exact layout, date, action text and journey pending |
| Job cards and feed | unified(), employer() identity variants, exact copy/schedule/pay, sticky feed and 180ms fade | Existing partial ports; source fixtures, identity variants, feed transition, layout and actions pending |
| Accessibility/device/locale | V18–19 settings, keyboard focus, text-scale, English/Amharic translations, preserve state | Some device options available; full locale, native semantics, keyboard, focus, rotation and all text-scale checks pending |
| Exceptional scenarios | V20 edge scenario registry, 12 scenarios and QA checks | Subset implemented; missing busy/expired/first-launch offline, exact fixture data and all transitions |
| Final craft | V21 contrast/spacing/icons/shadow, V22 fixes, all QA suites | Compare live HTML and Flutter across matching states, frame-by-frame where motion matters. Never mark a row verified solely on CI compilation. |

Source files inspected: app.html style blocks (base, motion, loading, gesture, splash, responsive/accessibility/localization, craftsmanship), connectionSplash(), splashHandoff(), animateDeck(), switchNav(), showJob(), animateClose(), rankItem(), rankedDeck(), categoryArt(), and qa/splash.py, qa/motion.py, ACCEPTANCE-CHECKLIST.md.

This checkpoint does not claim complete V22 parity. No production changes or edits to the reference.

### Second motion/priority pass

Implemented the V22 340 ms traveling pill and independent icon positions, compact/large-text column layout, exact priority seed and score/tier/tie ordering, 210 ms reverse Reader and sheet dismissal with handle tracking. Added ranking tests. Prior splash/motion checkpoint 5267377 passed full CI (run 47410794171). This pass requires its own CI and rendered comparison. Rapid-interruption morph fidelity, preview clock/priority panel and full dialog content remain pending.

### Reference data, Organic Fold identity and Focus Reader

Ported the original embedded PNG sample employer portrait byte-for-byte, the original Bright Studio logo path, initial and hidden identity modes, exact recurrence and Project Assistant fixtures, reference latest order, feed title/copy, and the original petrol Reader hero, job copy, timing and single More opportunity actions control. Removed the invented Apply action. Corrected supporting screen status/copy and Saved opportunities placement. Verified prior motion and ranking CI success at 4935b99 (run 47412277432). This source-port batch still needs its own compile, interaction and visual checks.

### Search and Agenda parity

Ported the editable Home searchline, independent search drafts and submit-to-Explore, reference filter ordering, location-aware nearby filter, exact result headings/counts/empty copy, and Clear action. Restored the full sculptural date-first Agenda card in My work, compact Home appointment, and View all activity sheet. Removed the unapproved notification dot. Dock maximum widths follow reference responsive limits. Pending CI and visual verification; remaining localization, loading/scenario coverage, recruitment form/terms fidelity and interaction regression gates remain open.

### Loading simulation pass

Fixed the Agenda syntax regression. Added V22 2100/4400ms connection durations, 3200/180ms branded minimum, .28/.68/.92 section reveal schedule, retained-data refresh, 1500ms success notice, initial offline/error veil and retry/exit, pull threshold 84px, and preview loading mode/network controls. Skeleton blocks currently use relative component geometry rather than measuring each individual text run as the HTML does. Gesture exclusions, exact shimmer/mark animation and visual comparison remain open. Previous employer/Reader CI 47412981318 passed; Agenda CI 47413241324 failed a missing closing parenthesis corrected in this batch.

### Recruitment and exceptional data scenarios

Ported V22 recruitment update versus full journey, exact fact/status/timeline copy, invitation interest/offer decisions, confirmation and history states, and reschedule requested time/note with original attendance restoration. Added regression tests for withdrawal and the fixed demo clock. Added expired, busy and cold-offline scenarios, source-specific long/missing-pay/profile/new/identity mutations and busy invitation/activity fixtures; suppress deck dots above seven items. Date input uses a text field rather than the browser's datetime-local control; exact native picker, focus restoration, remaining empty/profile/identity visual details and localization need further work. Loading CI 47413898673 passed. This batch awaits its own CI.

### Localization and focus pass

Generated the Amharic dictionary and Gregorian month/day names from the frozen V22 source, including its V20 additions; ported counts, relative dates, currency and action translation rules. Added inherited locale with reversible language choice, localized text and primary controls, Ethiopic font/line-height handling, measured localized dock labels, and tests. User-entered search drafts and reschedule note remain untouched. Added modal focus scope, heading focus, Escape dismissal, background focus/semantics isolation and focus return. Source translation gaps for strings that previously diverged from V22, native assistive technology validation, large-text bounds, and exact visual comparison remain open. Recruitment CI 47414771512 passed. This batch awaits CI.

### Swipe and responsive correction

Corrected the localization compiler errors with non-null Dart pattern matches. V22 swipe now locks at 12 logical pixels, uses a 1.4 horizontal dominance ratio, 24% resistance capped at 34px, commits above 45px and excludes action-button starts; cancellation resets the offset. Added pure and widget gesture regression tests. Restored single-card controls suppression, Home-only active-tab scroll reset, original empty-state copy, wrapping feed chips and larger sticky header allowance at high text scales. Responsive geometry remains an interim correction rather than measured HTML parity. CI for this revision is pending.

### Adaptive layout pass

Centralized V17 viewport rules: expanded/max-content gutters, tablet top spacing, two/three-column feed/Agenda, source spotlight/discovery ratios and gaps, short-landscape dock dimensions, and V18 large-text adaptive feed and one-column discovery/intent wrapping. Added breakpoint tests and a discovery layout matrix (five viewport widths × four text scales). This does not establish pixel parity; reference capture and Flutter render comparisons remain required. New tests have not yet run.

### Rendered comparison infrastructure

Latest previous combined CI run 47416804506 passed analysis, widget tests and release web build. Added an isolated direct-viewport QA mode plus a Chromium capture runner with pinned font byte checks, 30 resting/interaction/data cases and six wall-clock splash checkpoints, paired screenshots and numeric differences. This is diagnostic infrastructure; no screenshot has yet been generated by this new runner and no visual parity claim is made. Static comparisons intentionally use reduced motion; animated capture samples record actual timing. CI now uploads a separate comparison artifact. Frozen V22 files are unchanged.

### Action sheets and preferences source correction

Restored the original long-press action menu labels and selected-state behavior, read-only share preview with copy/fallback selection, reversible type preference, hide confirmation/Undo/Done, four exact report reasons with required selection and sample-only completion, and separate Notifications versus Your activity routes. Restored all four location choices, workspace choices, full filter labels and Profile connection controls. No real report or hiring action is sent. These changes are source-grounded; visual comparison artifact from the preceding revision was not yet available. The new revision requires CI and rendered review. In-sheet toast layering and exact report/dropdown rendering remain to verify.

### Recruitment form fidelity correction

Matched V22 minute-precision local date validation (reject calendar overflow and timezone/seconds input), fixed input border, padding, minimum height and inherited text weight, removed the unapproved visible character counter while retaining the 240-character limit, and restored muted future-stage icons. Added invalid-calendar regression tests. The native/browser datetime picker is still not ported; the Flutter text input remains an acknowledged mismatch. Source-only changes; CI and rendered verification pending.

### Sheet transition and notification correction

Restored V22 sheet widths/heights at the 720px breakpoint, full-width Reader/Recruitment Journey surface with responsive content insets, white sheet surface, handle color, 220ms backdrop entrance and child-relative sheet slide. Replacing content within the same modal geometry no longer restarts entry; a recorded offer response retains its full-screen journey. Restored the V22 1600ms auto-hide toast, 200ms fade/20px movement, 18px bottom offset, pill geometry and noninteractive live-region semantics. Toast remains below the modal layer, matching the frozen HTML's document toast versus native modal top layer; exact in-dialog visibility is not yet browser verified. This is source-level correction; CI, geometry captures and interaction tests remain pending. The dialog chrome/title and Back button still require a dedicated pass.

### Modal chrome and validation repair

CI run 47423946950 failed analysis because the prior date-validation patch corrupted the regex literal. Repaired the source while retaining strict calendar tests. Restored the common ClickWork · Mock preview label, circular 44px soft close control, content-level heading focus and full-width Back dismissal from the frozen dialog. Reader and recruitment content headings are not duplicated. Source changes only; exact text case, modal scrolling and fallback focus when the trigger disappears remain open. New CI required.

### Browser startup and fallback focus correction

CI run 47425161922 passed both analyzers, widget tests and release build. Downloaded diagnostic artifact 15891375470: Flutter captures are absent because the browser raised `Incorrect locale information provided` before first frame. Compiled web engine uses Intl.Locale for navigator languages; QA now sets an explicit en-US browser locale on both sides (Amharic remains selected by the existing application locale control), logs page errors immediately, and records startup diagnostics on timeout. This is a targeted fix, not yet verified in CI; no readiness timeout is suppressed. Restored reference fallback to the active dock control when the original dialog trigger no longer has usable focus. Actual keyboard traversal, modal scrolling and native screen-reader verification remain open.

### Modal scrolling and keyboard viewport correction

CI 47489277055 passed analyzer, widget tests, release and quick rendered comparison after the explicit locale correction. The frozen HTML dialog uses one overflow surface including its handle, chrome, content and Back action. Flutter now shares that single scroll surface, keeps full journeys full-height, limits keyboard-visible sheets to viewport minus 8px, hides the dock while the keyboard is present, applies 24px screen bottom padding and preserves preview scale instead of shrinking the entire device. Added widget tests for common scroll structure, Escape dismissal and dock recovery. New tests and physical keyboard/browser behavior still need verification; no visual sign-off is inferred.

### First rendered Home comparison corrections

CI 47489845347 passed all routine checks including new modal/keyboard tests. Reviewed successful comparison artifact 15919399445 (prior commit da14dd9; Home geometry unchanged in 891b76f). At 390×844, 46.5111% of pixels differ at any RGB delta, 20.5307% exceed 16 in at least one channel, mean absolute RGB error 20.8455. The Flutter spotlight starts about 9px above the reference; discovery heading about 20px above. Restored V22 explicit control density and minimum heights for header, search, deck, discovery and filter buttons; corrected border, search content insets, label weights/spacing, card kicker line height, discovery row padding/gaps, stack radii, disabled control appearance, and the reference unread notification dot tied to state. The prior splash 250ms sample was actually captured at 627ms; do not infer animation parity from mismatched wall-clock samples. New CI and matched captures required to quantify improvement. No historical reference changed.

### Rendered correction build repair and splash sampling integrity

CI 47490466813 failed playground analysis because the compact ternary syntax `==0?.35` / `==ids.length-1?.35` was parsed as null-aware access. Repaired both using explicit 0.35 and 1.0 values. No new Home captures were available from that run. Warmed browser screenshot path before splash navigation; record pre/post capture elapsed times and only score splash pairs whose intervals both fall within target ±80ms. Out-of-window pairs are labeled UNMATCHED and preserved as diagnostic evidence, not scored as matched frames. This tolerance is a QA sampling filter, not an approved design tolerance or frame-perfect test. Quick CI remains a capture/compile check, not a motion acceptance gate. Exact phase alignment and deterministic splash testing remain open.

### Second measured Home correction

CI 47490727336 passed with no capture failures or browser errors. Artifact 15920641646: standard Home 390×844 mean RGB error 14.2296 (previous 20.8455), pixels >16 channel delta 15.73% (previous 20.5307%), any delta 43.9011%. This is improvement, not parity. The new screenshots put Flutter spotlight top at y229 vs HTML y223 (6px below); CSS specificity makes the greeting location control 38px on phones and 44px on tablets, so restored that height. Pixel samples of the card background agree closely with the reference's farthest-corner elliptical radial gradient and 60% stop; replaced the circular Flutter approximation with the CSS ellipse. Corrected phone dock flex allocation to account for the active 16px and inactive 4px padding before proportional growth. Five of six splash captures were excluded by the timing filter; the only matched sample was 3500ms, after the splash. Deterministic animation sampling is still necessary. New CI and renders required before claiming improvement from this patch.

### Delivery batch: remaining visible states and local flows

Latest verified CI before this batch: 47491230886 (d40374a). Restored incomplete-profile Home CTA, local occupation form and display, translated search matching, explicit expired label/Reader warning, sample-data endnote. Added expired-card regression test. These are source changes pending new CI. No additional screen design or production API was introduced. Native datetime selector, deterministic splash matching and remaining exact visual deviations are explicitly deferred to consolidated prototype acceptance/polish, not marked complete.
