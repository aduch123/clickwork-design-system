# ClickWork — start here

This is the durable entry point for every new conversation or coding agent. Do not depend on prior chat transcripts. Read this file, [AGENTS.md](AGENTS.md), [PROGRESS.md](PROGRESS.md) and [WORKFLOW.md](WORKFLOW.md) first; then load only the relevant product, UX and design specifications.

## Mission
Redesign the existing Ethiopian employment and recruitment marketplace into a distinctive, usable, technically feasible product across worker and employer workspaces. Existing application and backend are a foundation, not a constraint on every UX decision; a justified backend change is possible after its impact is understood. The goal is the entire application, not endless Worker Home polish. The owner wants rapid, substantive batches and a separate phase of integration into the actual application.

## Authority and branch
- GitHub: aduch123/clickwork-design-system. Active development and current documentation: feat/flutter-foundation. Main is the previously approved reference baseline and does not contain this latest implementation. Do not assume main is current; review/merge only with explicit approval.
- Locked Worker Home visual/behavior reference: [app.html](references/worker-home-v22/app.html) (canonical inner app), [index.html](references/worker-home-v22/index.html) (embedded preview wrapper), [DESIGN-REGISTER.md](references/worker-home-v22/DESIGN-REGISTER.md). Keep archived bytes intact. Historical statuses inside archives are not current project statuses.
- Explicit owner approvals and accepted decision records control scope. [DESIGN.md](DESIGN.md), [COMPONENTS.md](COMPONENTS.md), [UX.md](UX.md) and extracted tokens describe the reference; resolve disagreements against exact source, not assistant guesses. Flutter is the implementation target, not a license to redesign V22.
- Current Flutter prototype is a review candidate, not production-integrated or certified pixel-perfect. All actual application behavior in playground is simulated. Supporting destinations are navigation demonstrations, not approved final screens.

## What to read for a task
| Task | Read |
|---|---|
| Product requirements, roles, scope | [PRODUCT.md](PRODUCT.md), [application context](docs/integration/application-context.md) |
| Information architecture, journeys, screen roadmap | [UX.md](UX.md), [screen inventory](docs/screens/INVENTORY.md) |
| Visual design | [DESIGN.md](DESIGN.md), [docs index](docs/README.md), tokens/, [decision register](DECISIONS.md) |
| Component reuse/implementation | [COMPONENTS.md](COMPONENTS.md), [component contracts](docs/components.md), packages/clickwork_ui/ |
| Gestures, state and transitions | [interaction](docs/interaction.md), [motion](docs/motion.md), [interaction contracts](docs/interaction-contracts.md) |
| Home specifically | [screen specification](docs/screens/worker-home.md), [parity register](docs/v22-parity-register.md), exact V22 HTML/CSS/JS |
| Integration | [application context](docs/integration/application-context.md), [prototype handoff](docs/prototype-handoff.md) |
| Testing/review | [testing](docs/testing.md), [PROGRESS.md](PROGRESS.md) |

## Non-negotiables
Modern Organic, Digital Craft, exact approved symbol and palette. Reuse foundations but do not force all screens into the Home composition. No invented requirements, employer identity, compensation, live messages or authoritative ranking. English/Amharic, responsive states, accessible controls and reduced motion are part of design, not afterthoughts. No secrets or private production data in this publicly visible design repo. Do not use exact historical production repo identifiers until verified.

## Continuity
Before starting, check current branch/head and PROGRESS.md; after meaningful changes, update the screen/component spec, decision record if needed, and PROGRESS.md (verified evidence, gaps, next work). Never treat a green build as user design approval. Avoid repetitive micro-commits and needless CI polling; do substantial work and verify in batches. See WORKFLOW.md.

## Parallel workstreams
Owner + ChatGPT design upcoming screen groups while Codex implements already approved designs. Read [HANDOFFS.md](HANDOFFS.md) for queue, handoff pins and task status. The first Codex task is [W01 Home prototype completion/review](handoffs/W01-home.md), ready to assign, not yet launched. Actual-app integration is a separate task type and requires verified repo/authorization. Home V22 and Explore V4 E are approved; W03 opportunity detail/application design discovery is current. Work on isolated branches/worktrees, reconcile shared changes through review. Do not pause design solely because implementation is underway.

## Product-led creative rule
Audit actual app code as evidence, not a ceiling. Owner explicitly reaffirmed on December 5 that redesign can extend to product/business logic and justified backend changes. Explore alternative UX and compositions before locking designs; distinguish as-is contracts, approved target behavior and proposed changes. Generated images are directional only; approve actual interactive design. See WORKFLOW.md. Actual-app integration and backend changes require their own authorized tasks.

## New-chat entry and evidence limits
Use [NEW-CHAT.md](NEW-CHAT.md) as the copyable bootstrap prompt for the design stream. Current context consolidates recovered decisions and the preserved reference; it is not a verbatim archive of every old conversation. The owner plans to supply the two sanitized actual-app codebase ZIPs. Audit them read-only when accessible, record nonconfidential findings and proposed improvements separately, and continue creative exploration rather than treating the current backend as a ceiling. See [application context](docs/integration/application-context.md). Do not commit the source ZIPs to this public repository.

## Latest source intake
December 6: both actual application ZIPs were supplied and reviewed. [Product alignment notes](docs/integration/product-alignment.md) summarize the design-relevant as-is model and reconciliation questions; detailed audit was delivered privately. Prior waiting-for-source language is historical. Future chats should obtain authorized access to the snapshots or current app repos for exact source/contract questions; do not pretend public design documentation contains private application source. Initial W03 discussion started; original ZIPs could not be reopened in that discussion, so exact application contracts remain unverified.

## Mobile visual experiments
Explore V1 design work lives on `design/w02-explore` (`experiments/worker-explore/index.html` and DESIGN-REGISTER.md). Approved public preview uses separate `gh-pages` branch with static mock demo only; Pages is enabled, and V4 deployment succeeded at https://aduch123.github.io/clickwork-design-system/. See latest PROGRESS.md. No private source or data is published; no main merge or design approval implied.

## Approved Worker Explore
Adaptive Craft V4 E approved December 6; exact frozen source references/worker-explore-v4/index.html (original design commit 0d7ef14635c554e0922e84920d49079459b4d18b). W02-P ready to assign; see handoffs/W02-explore.md and current queue. Existing Home V22 unchanged; no production integration implied. Suggested next creative stream W03 Opportunity detail/application.

## New-chat resume: W03
Read [W03 working design spec](docs/screens/worker-opportunity.md). The preceding chat reviewed the actual V22 Reader and proposed C Adaptive Focus Reader + Progressive Application; not owner-approved. Continue UX discussion, not a redesign of frozen Home/Explore. See updated NEW-CHAT.md for bootstrap. W01-P and W02-P status remains ready/not confirmed launched. Preserve approved references and phone preview history.
