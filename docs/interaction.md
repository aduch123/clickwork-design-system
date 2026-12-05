# Interaction — approved V22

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

## Local job actions

Save/unsave, share sample text (clipboard or manual copy), lower the rank of the corresponding job type in For you, hide with explicit confirmation, restore through Profile, report with reason and explicit submission. Hide excludes the listing from discovery and spotlight, but retains saved jobs. Latest is not demoted by the preference. All actions are session-local; no live links or reports, and no real recruitment requests. These specific mechanics are implementation decisions to review. Production persistence, recommendation feedback, reports, trust and authorization require backend integration.

V22 fixes: restore dialog heading and focus on content updates. Withdrawing a reschedule restores prior confirmed attendance; the original appointment remains unchanged. Production ranking policy and backend implementation remain provisional.

## Current implementation and complete flow contracts

See [interaction-contracts.md](interaction-contracts.md) for trigger/action/state/feedback/recovery matrix, form/modal details and toast. Shared ReferenceMotion and ReferenceSwipe implement reference timings and resisted swipe (axis lock12px, ratio1.4, commit >45px, resistance .24, max travel34px); physical-device verification remains open. Prototype uses session-local data and not the real business contract. Never equate mocked flow with production eligibility or authorization.
