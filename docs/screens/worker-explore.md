# W02 Worker Explore — Adaptive Discovery

Status: **Design approved — Adaptive Craft V4 (E)**, December 6, 2026. Frozen [reference](../../references/worker-explore-v4/index.html); [W02-P handoff](../../handoffs/W02-explore.md) ready to assign. Historical proposal/status text below is retained as design history; final approval supersedes it. Flutter implementation/acceptance and production integration remain pending.

## Purpose
Help workers find work matching their intent, location, schedule and circumstances. Home prioritizes actionable opportunities; Explore offers deliberate discovery. Avoid a second Home dashboard and unnecessary intermediate screens.

## Agreed direction
Three fluid states, not tabs: open discovery (immediately browsable marketplace), focused search (query/history/suggestions), refined results (visible editable criteria). Direct Home search or shortcut entry opens matching results without repeating discovery. Reuse Organic Fold, Floating Pill and shared visual/motion language; Explore has its own more utilitarian composition. No final visual design approved.

## Proposed next design decisions
- Compact header/location selector, prominent search, quick filters for work type/schedule/workplace/pay, clear result context, feed and sort, existing dock. Candidate For you vs All opportunities view; decide whether personalization belongs in default Explore and how it relates to Home. No extra Spotlight or Agenda.
- Progressive filters: quick dimension controls and a complete refinement sheet; same query state, draft/commit/reset behavior, visible active criteria. Within dimension alternatives may be OR, between dimensions AND, subject to verified backend support or approved API changes. No silently incompatible combinations.
- Search focus should reveal relevant recent searches and useful suggestions, not hide results permanently. Search submit enters results; clearing query/filter preserves independent criteria. Preserve last Explore state on tab reselect; Home shortcuts explicitly change relevant criteria and display inherited state.
- Location scopes: all areas, manual area and near me; permission refusal/unknown origin has manual fallback; nearest sort requires valid origin. Keep remote workplace independent of geographic scope.
- Work today means scheduled today, not posted today; verify/propose schedule-date filter. New this week uses publication time. Recurring is a schedule dimension, not exclusive job type. Daily Work shortcut maps to short-assignment semantics, not all scheduled work. Define exact stable employment and flexible intent criteria before approving.
- Unknown/negotiable/unpaid pay remain distinct; minimum pay must pair with pay period and currency. Do not invent result counts or match scores. Filter availability/capability and zero-match state must be honest.

## Source grounding
Read-only review December 6 of owner-supplied frontend and backend: existing search surface has recent query+filter+area history, mode For you/Browse, scope, workplace/schedule, compensation and publication date, cursor pagination; adaptive backend supports independent work dimensions, mode and newest/nearest sort, scoped geography, category/subcategory, pay constraints. Adaptive backend path is feature-gated. Full multi-select and live result counts not established. Keep precise private contract details in owner-authorized source; see [product alignment](../integration/product-alignment.md). Propose product changes without treating as-is support as a ceiling.

## Next
Discuss content hierarchy, personalization/sort, progressive filters and search state; then explore distinct compositions and interactive behavior. Review with owner, record final specification and freeze reference, then prepare W02 implementation handoff. Codex W01 task can proceed independently if launched. No new code or reference modifications in this decision record.

## Accepted UX decisions — December 6, follow-up
Owner agreed to all recommendations in the preceding UX discussion. This locks the following direction, not a final visual layout:
- Single adaptive opportunity feed with sorting control, not duplicated For you / All opportunities tabs. Home handles proactive recommendations; Explore emphasizes deliberate worker-controlled discovery. Default ranking and available sort choices still require exact definition and source/contract mapping; existing newest/nearest support does not imply additional sorts.
- Compact Explore header with location access, prominent search, quick refinement (work type, schedule, workplace, pay), results context and sort, Organic Fold listings and Floating Pill navigation. No large hero, Spotlight or Agenda duplication. Placement, geometry, labels and visual treatment remain open for composition exploration.
- Progressive refinement: quick filters, dedicated advanced refinement, visible individually removable active criteria. Filters transform the same feed, not a separate results destination. Preserve query while refining, preserve other criteria when clearing query, show recent searches/relevant suggestions while focused, submit into matching results. Contextual intents and direct Home entry remain part of Adaptive Discovery.
- Distinguish accepted UX intent from implementation semantics: exact facet combinations, geographic/remote rules, ranking defaults, work-today scheduling, pay comparisons, history and capability gates require source-grounded detail or explicit proposed backend changes before implementation. No fabricated counts, unsupported claims or silent criteria changes.

## Next: visual composition exploration
Compare genuinely different marketplace compositions (e.g. editorial open canvas, compact control rail, context-led filter composition). Reuse exact approved Organic Fold, Floating Pill, palette and type system. Give feed space priority; judge density, scanability, active-criteria visibility, thumb access and sticky behavior. Concepts are exploratory, not final designs. Review chosen direction before building the interactive prototype; no W02 Codex handoff until approved.

## V1 visual composition experiment
Three concepts implemented on isolated design/w02-explore branch at a3b9d2710cc53e86af7bafc1b1445d6f8ea0e582; `experiments/worker-explore/index.html` and design register are there. Exact reference-derived Organic Fold, dock and reader reused. Same sample filters/search and data across compositions; sort only newest in this first experiment; nearest/permission and exact backend mapping pending. Preview switcher external to app. Public preview-only gh-pages branch prepared; publication not yet enabled/verified. No final visual approval or handoff. Review on phone and compare visual hierarchy, feed space, control access, active criteria and overall craftsmanship.

## V2 refinement candidate
Owner chose Organic Precision hybrid direction after confirming the V1 Pages preview worked. Added D to comparison playground (adf7480 design / b80cace preview), default for a new V2 session. Compact expressive title, asymmetric location/search geometry, jade advanced filter action and equal-width quick controls with counts and down chevrons. Reuses exact existing cards/dock and V1 sample state. Next owner review and detailed interaction refinement; final reference not locked.

## V3 interaction candidate
Refined D with persistent compact search/quick filters (non-sticky on keyboard/short viewport), explicit focused submit, contextual intents, single-row removable criteria, transactional sheets and sample match counts, 180ms feed reveal. V2 retained at /v2/index.html. Design 839c134; preview f376e10. Two scripts syntax-checked and eight isolated fixture filter tests passed; actual browser/phone validation still pending. No final reference approval.

## V4 research-led refinement candidate
Adaptive Craft (E) is an experimental extension of approved Organic Precision direction, not final approval. See design branch RESEARCH-V4.md. V3 sticky stack reduced to search row; contextual intents remain available, search suggestions react to typed text, recent discovery trails restore criteria locally, filters show draft facet counts, and empty state offers explicit single-criterion relaxations with fixture-derived counts. No real backend or alerts; no new production functionality approved. E/D comparison and physical-device QA required. V3 archived on preview branch.

## Final design lock
Owner explicitly approved E Adaptive Craft V4. Canonical frozen executable is references/worker-explore-v4/index.html; source commit 0d7ef14635c554e0922e84920d49079459b4d18b, blob 2f534f3147e7f6d2c2547648d083f31d6f4ede79. Exact E geometry, components, behavior and motion govern prototype parity. Earlier A–D, comparison header/reset and test tooling are not product UI. V22 Home unchanged. Use exact reference and W02-P handoff for implementation. Prior fixture tests are not production or physical-device acceptance; nearest/live counts/production contracts, new localization and resilience gaps remain to resolve. W03 complete opportunity detail/application is separate from existing linked Reader.
