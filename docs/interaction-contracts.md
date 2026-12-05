# Interaction, forms and feedback contracts

V22 approved Home interaction source is app.html. The rules below describe visible target behavior, not production backend semantics. See interaction.md for ranking and gesture policy, motion.md for timing. Every future flow must document trigger, precondition, state transition, feedback, error, cancellation and accessibility.

| Trigger | State/change | Feedback and recovery |
|---|---|---|
| Home search submit/type/intent | Navigate to Explore with filter/query; preserve independent draft | Results count; Clear; no-match versus empty market; scroll result start |
| Tap job/card action | Focus Reader | Keep origin/scroll; explicit More actions; close/back/Escape |
| Hold card body | Opportunity action sheet | Reference long-press threshold 560ms, tolerance 12px; visible Reader alternative; no consequential action on hold alone |
| Bookmark | Toggle local saved ID | 300ms save-pop on save, labeled control and short toast; saved state shared across surfaces |
| Fewer / hide / restore / report | Demote type in For you; hide excludes discovery/spotlight but not saved; report reason required | Explicit hide/report action; undo/restore via Profile; no actual report from prototype |
| Deck button / horizontal swipe | Eligible stable-ID next/previous; no loop | 310ms enter/270ms resize, resisted drag, cancelled/vertical swipe no change, buttons always usable |
| Tap nav | Change destination | Directional slide + anchored pill; preserve each tab scroll/draft; Home reselect scroll top |
| Tap Agenda / priority response | Contextual Sheet or full Journey | Actual heading focus, original trigger restored or active tab fallback; close/back/Escape; handle drag >72px dismiss for compact only |
| Confirm attendance | Sample confirmed status | Existing appointment remains; accessible status, updated deck/Agenda |
| Reschedule | Show preferred new time + optional note form | Validate minute-precision future EAT time, preserve original appointment; note max240; withdrawal restores prior confirmed state; native picker pending |
| Offer/invitation response | Review → confirm acceptance/interest/decline | Explicit confirmation; local response recorded and resolved item removed; history updated |
| Profile completion | Preferred occupation field, required nonblank max90 | Local preference saved; no forced onboarding block |
| Refresh | Pull >=84px / retry | Preserve existing cached content; status/recovery; no fake real data |
| Cold launch | Brand sequence then skeleton/ready or error | Retry or exit failure; no exposure of unready content |

## Modal/form geometry and accessibility
Compact dialog bottom aligned, width min(430, viewport), max-height min(88dvh,740) standard; wide width up to560 and max min(86dvh,850). 26px handle area, 42×4 handle, asymmetric top radii 26/42; 44px circular close with 26px × glyph, mock preview kicker, actual content heading, full-width petrol Back (12px radius, 12px padding, margin20). Full Reader/Journey uses ivory full viewport with approximately 740px content column on wide, no handle, divided chrome. Single overflow surface including header/content/Back. Use exact source responsive padding and semantics. Flutter implementation still under review. Keyboard hides dock; screen bottom padding24; compact available viewport minus8; no unnecessary preview shrink. Source dialog focus must return to original connected trigger or active dock tab.

Recruitment field: white fill, line border, radius10, 12px padding, minimum44px, visible label, no displayed counter for optional note. Text field implementation validates strict calendar values; true native picker remains pending. Report dropdown requires reason; share sample text read-only copy with fallback. Error states don't reset input unnecessarily. Never assume user-entered occupation or note is translatable. No production validation schema invented here. For new forms document real contract and accessibility rather than copying prototype-specific inputs.

## Feedback
Toast fixed bottom18, centered petrol pill, padding10 vertical/17 horizontal, 13px text, radius100, enter/exit 200ms ease +20px translation, visible about1600ms; no focus stealing. Loading and recruitment state updates must remain semantically available, not rely solely on color or motion. Browser/native top-layer behavior still needs verification.
