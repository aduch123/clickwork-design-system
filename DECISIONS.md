# Decision register

Current index of accepted decisions, historical experiments and open choices. See exact [V22 design register](references/worker-home-v22/DESIGN-REGISTER.md) for history. Do not treat historic status wording as current. Date: December 5, 2026.

| Decision | Status | Rationale / evidence |
|---|---|---|
| Redesign whole existing ClickWork product; backend changes may be proposed | Accepted scope | Original December 4 discussion; improve experience beyond copying current UI |
| Modern Organic + Digital Craft | Accepted | Original Home art direction, typography selection and V22 |
| Sculptural Spotlight, Open Glyphs (small thin centered daily bolt), Agenda above recommendations, Floating Pill | Accepted | Approved component experiments consolidated in V22 |
| Organic Fold unified across all employment categories | Accepted | Earlier V3 regular/date-led daily/structured brief project experiments superseded by unified listing in V22 |
| Focus Reader; Fluid Canvas; Directional Slide + Anchored Morph; Stacked Opportunities + Contextual Morph; Direct Explore; Contextual Sheet + Recruitment Journey; branded loading; essential gestures | Accepted | Eight V22 interaction systems; preserve exact behavior, see interaction.md |
| Nearby/New this week/Remote/Work today; For you/Latest | Accepted | Home refinement |
| Exact V15 logo; Connection 3.2s handoff; reduced motion | Accepted | V15/V16 reference and V22 |
| V17–V22 responsive, accessibility direction, English/Amharic, exceptional states, craftsmanship and recruitment corrections | Accepted design direction | Native compliance and real-device QA not yet established |
| HTML for original interactive exploration; images directional only; Flutter shared implementation | Accepted | ADR 0002; later Flutter PoC approval supersedes default full duplicate HTML workflow |
| Frozen V22 source, new screens not automatically approved | Accepted | ADR 0001; no silent redesign |
| Two-tier CI and meaningful implementation batches | Accepted | December 4–5 discussions; quick routine, full consolidated QA, no excessive wait/polling |
| Separate prototype and actual-app integration | Accepted | December 5 clarification; reuse widgets, no production state in mock |
| Repository as persistent project context | Accepted | December 5 user request; entry point, specs, status and decisions maintained |
| One design repo, branch isolation and review | Accepted | ADR 0003; main remains reference baseline, active branch contains current implementation |
| Repository visibility | Observed public; prior ADR says private | GitHub search Dec 5 reports public. Do not change visibility without owner decision; no confidential/private production information here. |

## Open / not approved
Production ranking, API contracts, lifecycle and authorization, payment/trust scope, final employer navigation and all non-Home screen compositions, launcher/auth design, production localization architecture, native calendar/keyboard/physical-device testing, exact animation parity, final Flutter Home acceptance. Do not infer approval from an early experiment or green CI. Full rejected-alternative rationale not recoverable; where evidence absent mark unknown. Keep source and outcome of new design choices in separate ADR files.

Records: [0001](decisions/0001-design-baseline.md), [0002](decisions/0002-flutter-shared-ui.md), [0003](decisions/0003-repository-workflow.md), [0004](decisions/0004-delivery-context.md).

## Parallel delivery decision
Owner requested ChatGPT + owner continue creative design while Codex implements completed designs (December 5). Accepted parallel workstreams, task-specific branches, pinned approved references, shared handoff queue, review before acceptance, and separate actual-project integration task type. [ADR 0005](decisions/0005-parallel-design-implementation.md) records the agreement. Implementation branch/worktree conventions are operational recommendations, not a product design decision.

## Product-led redesign reaffirmation
December 5: owner clarified that providing frontend/backend codebases must not limit redesign to existing backend functionality. Accepted principle: improve product, UX and UI together, propose justified backend changes, distinguish existing implementation from target design and obtain approval before modifying consequential business rules. Original Home's four composition explorations and iterative component/interaction experiments are methodology evidence; their rejected/superseded compositions are not final design requirements. No new feature or production change approved by this clarification.

## Worker Explore UX direction — December 6
Owner agreed to Adaptive Discovery with Living Marketplace default, rather than a separate intent dashboard or search-only flow. Keep discovery directly browsable, with contextual search and refinement, and reuse the approved system without copying Home composition. Detailed interactions, screen layout, backend extensions and visual design are not approved yet. See [W02 spec](docs/screens/worker-explore.md).

### Explore refinement decision
Accepted December 6: single adaptive feed + sort, three-layer progressive filters, continuous query/refinement and clear behavior, compact marketplace hierarchy using existing listing/navigation components. Avoid duplicating Home's personalized/general feed tabs, hero and Agenda. Final visual treatment and exact backend semantics remain open.

### Explore visual refinement direction
Owner accepted Organic Precision as refinement direction: B structure and density, A typography/spacing, C organic geometry, predominantly ivory with no large petrol header. Fourth concept D is an experiment, not final reference approval. Original A–C retained for comparison.

## W02 final design approval — December 6
Owner approved Adaptive Craft V4 E. Freeze exact executable source, preserve experimental comparison versions but exclude A–D and lab controls from implementation. W02-P may be assigned to Codex for prototype fidelity; backend integration, acceptance and device QA remain separate. Existing V22 Home stays canonical. W03 detail/application proposed next, not approved design.

## W03 composition direction — December 6
Owner explicitly selected C Decision Studio from W03 V2 (design commit cde3d1543862fd116e7399d14219b7068511cd8d). Direction approved; final screen and application design not yet frozen. Refine adaptive modular composition, focus lenses, visual/motion craftsmanship, continuous quick/guided application, and exceptional states before final acceptance. Preserve V1/V2 and locked W01/W02.

## W03 V4 product-led job details — owner approval, December 6
Owner approved V4 (design commit 9e9d487b34087f8d0da125c776d62e1c84189b0f). Preserve the approved content model, plain-language terminology and selected Studio direction. Final visual/interaction polish, rendered QA, source-to-proposed content gap analysis, employer posting counterpart and commercial policy review remain before final reference freeze and implementation authorization. V4 approval is not authorization to change production APIs or resolve the worker credit policy without discussion.

## W03 V5 visual approval — December 6
Owner explicitly approved V5 after requesting restraint. Lock visual direction and complete job-content baseline at design commit 4b73311b61d6be81bad29757d2f4c239f3125087, blob f8c3fb59c41d6d00054876ba54e4074b72b04b5d. No further aesthetic iterations unless requested or required by verified usability defects. Technical gap analysis, commercial/credit policy decision, actual rendered QA and implementation authorization remain open. Approval of visual design does not approve new backend contracts or actual charges.

## W03 implementation staging — December 6
At owner's request, deliver audit and handoff together. W03-P ready to assign for exact approved V5 mock reference implementation. Do not conflate prototype approval with production authorization. W03-I blocked on approved extension contract/employer posting design, one-day application routing (current adaptive DATE without deliverable derives SHORT_ASSIGNMENT), credit policy, actual app targets and QA. Proposed new fields are not approved wire names. Preserve existing application security/idempotency and private source boundary.
