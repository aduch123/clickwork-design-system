# Parallel workstreams — design-to-Codex queue

Read CONTEXT.md, AGENTS.md, WORKFLOW.md and PROGRESS.md. This is the shared handoff queue, not a claim of a running Codex session. Owner launches each implementation task separately. Design can continue immediately on independent work.

| ID | Workstream | Scope | Status | Handoff |
|---|---|---|---|---|
| W01-P | Codex | Existing Worker Home Flutter prototype completion, review and fixes against V22 | Ready to assign; not started in Codex | [W01-home](handoffs/W01-home.md) |
| W02-D | Owner + ChatGPT | Explore product/content/UX and visual design | Approved V4 E; frozen | [W02 Explore](docs/screens/worker-explore.md) |
| W02-P | Codex | Implement approved Explore V4 Flutter prototype | Ready to assign; not launched | [W02 Explore handoff](handoffs/W02-explore.md) |
| W03-D | Owner + ChatGPT | Opportunity detail and application experience | Initial UX discussion started; direction proposed, approval pending | [W03 working spec](docs/screens/worker-opportunity.md) |
| W01-I | Codex, later | Integrate accepted Home UI into actual app | Blocked: accepted prototype and verified actual-app target/contracts needed | [Integration handoff](docs/prototype-handoff.md) |

Add new handoffs only after explicit design approval; a task can cover a screen family rather than one widget. For new screens design may use Flutter on isolated branch or a targeted HTML experiment, not automatic duplication. [Template](handoffs/TEMPLATE.md).

## Status protocol
Draft → Ready to assign → Assigned/in progress (only when confirmed) → Review requested → Changes requested / Accepted. Track design approval, prototype implementation/verification, and production integration separately. Blocked tasks state cause and independent work available. Do not treat queued as assigned, CI green as design acceptance, or mock behavior as production integration.

## Synchronization
Freeze each reference/spec/base commit. Codex works on impl/<task> branch, design work on design/<screen> branch; conventions can be adapted. No concurrent edits in same checkout. Codex writes task result on its own branch and returns commit/PR; owner/design reconcile queue on active branch at review. Do not let older task records overwrite newer design decisions. No main merge or tag without owner approval.

W02-D: Organic Precision V2 candidate available in design branch; owner review pending. W02 implementation not authorized.

W02-D: V3 interaction candidate committed (839c134); mobile review pending. V2 archived. Do not implement W02 in Flutter until approved.

W02-D: V4 Adaptive Craft research experiment available; pending owner review and validation. W02-P remains unauthorized until final Explore reference is approved.

## Current decision — December 6
Owner approved Adaptive Craft V4 E. Earlier W02-D pending/unauthorized notes above are superseded. W02-P ready to assign, implementation not launched or accepted; W01 status unconfirmed. W03-D is suggested next creative stream. Actual app integration remains a separate task.

W03-D: current discovery discussion preserved in docs/screens/worker-opportunity.md; no W03-P assignment authorized. Resume design review in new chat.

W03-D: V1 composition experiment committed at f6b736394d0b9b33e27c6028c9095a3b9ebeab2c; owner review pending, W03-P not authorized. W01-P/W02-P unchanged.

W03-D: V1 variants rejected as too similar; V2 comparison committed at cde3d1543862fd116e7399d14219b7068511cd8d, owner review pending. No W03-P handoff. W01-P/W02-P unchanged.

W03-D: C Decision Studio composition direction approved by owner December 6; final W03 design freeze and W03-P remain pending V3 refinement and review.

W03-D: V3 Adaptive Studio candidate committed at f82b650f27f5ae5b1b4a047ae633be083590c0f3; 96 isolated assertions passed, owner review and rendered QA pending. No W03-P handoff. W01/W02 unchanged.

W03-D: V4 content-first candidate 9e9d487b34087f8d0da125c776d62e1c84189b0f, plain-language and full job descriptions, owner review pending; employer posting and backend gap analysis required before implementation. No W03-P authorization.

W03-D: V4 approved as baseline; final V5 polish, actual rendered QA, product/technical gap map and commercial decision still open. W03-P not yet authorized. W01/W02 unchanged.

W03-D: V5 restrained candidate 4b73311b61d6be81bad29757d2f4c239f3125087, approved V4 archived. Owner review and real rendered QA pending; technical gap map and commercial policy decision still open. W03-P not authorized.

W03-D: V5 visual approval recorded; exact approved reference preserved at references/worker-opportunity-v5/index.html. Technical alignment, commercial policy and rendered QA pending; W03-P not authorized yet.

## Current W03 handoff — December 6
W03-D: V5 approved visual baseline, frozen. Technical gap analysis and prototype implementation handoff prepared together at owner's request. [Gap map](docs/integration/w03-gap-analysis.md). W03-P ready to assign (not launched): [handoff](handoffs/W03-opportunity.md), isolated Flutter prototype, mock only. W03-I production integration blocked on product/schema/employer posting decisions, one-day routing, credit policy, target repos and QA. W01-P/W02-P unchanged; no production source committed.
