# Parallel workstreams — design-to-Codex queue

Read CONTEXT.md, AGENTS.md, WORKFLOW.md and PROGRESS.md. This is the shared handoff queue, not a claim of a running Codex session. Owner launches each implementation task separately. Design can continue immediately on independent work.

| ID | Workstream | Scope | Status | Handoff |
|---|---|---|---|---|
| W01-P | Codex | Existing Worker Home Flutter prototype completion, review and fixes against V22 | Ready to assign; not started in Codex | [W01-home](handoffs/W01-home.md) |
| W02-D | Owner + ChatGPT | Explore product/content/UX and visual design | UX direction agreed; V1 HTML concepts on design/w02-explore, awaiting mobile review and approval | [W02 Explore](docs/screens/worker-explore.md) |
| W01-I | Codex, later | Integrate accepted Home UI into actual app | Blocked: accepted prototype and verified actual-app target/contracts needed | [Integration handoff](docs/prototype-handoff.md) |

Add new handoffs only after explicit design approval; a task can cover a screen family rather than one widget. For new screens design may use Flutter on isolated branch or a targeted HTML experiment, not automatic duplication. [Template](handoffs/TEMPLATE.md).

## Status protocol
Draft → Ready to assign → Assigned/in progress (only when confirmed) → Review requested → Changes requested / Accepted. Track design approval, prototype implementation/verification, and production integration separately. Blocked tasks state cause and independent work available. Do not treat queued as assigned, CI green as design acceptance, or mock behavior as production integration.

## Synchronization
Freeze each reference/spec/base commit. Codex works on impl/<task> branch, design work on design/<screen> branch; conventions can be adapted. No concurrent edits in same checkout. Codex writes task result on its own branch and returns commit/PR; owner/design reconcile queue on active branch at review. Do not let older task records overwrite newer design decisions. No main merge or tag without owner approval.

W02-D: Organic Precision V2 candidate available in design branch; owner review pending. W02 implementation not authorized.

W02-D: V3 interaction candidate committed (839c134); mobile review pending. V2 archived. Do not implement W02 in Flutter until approved.

W02-D: V4 Adaptive Craft research experiment available; pending owner review and validation. W02-P remains unauthorized until final Explore reference is approved.
