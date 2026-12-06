# Start a new ClickWork design conversation

Copy the following prompt into a new ChatGPT conversation with access to the design repository. It is intentionally branch-based so it loads the latest progress rather than a stale snapshot. If GitHub access is unavailable, supply a current repository export; do not pretend to have read it. Attach the sanitized frontend/backend ZIPs when the task requires the real application audit and they are not already accessible.

## Initial prompt

> Continue our ClickWork UI/UX and product redesign as my design partner, not just a coding assistant.
>
> Use https://github.com/aduch123/clickwork-design-system, branch feat/flutter-foundation. Check its latest commit and actually read CONTEXT.md, AGENTS.md, PROGRESS.md, WORKFLOW.md, PRODUCT.md, UX.md, DESIGN.md, DECISIONS.md, COMPONENTS.md and HANDOFFS.md. Follow links to the relevant screen, component, interaction, motion, integration and testing specifications. Treat the repo as our persistent context; do not rely on the old chat or assume you know its contents.
>
> Understand the existing product from the actual Flutter frontend and Spring Boot backend codebases when available. They are evidence of the current product, NOT limits on the redesign. Explore better product functionality, UX, workflows, navigation, business rules and UI. Propose justified backend changes where needed; distinguish verified current behavior, approved target behavior, proposals and unknowns. Never invent existing API capabilities.
>
> Continue our original creative process: compare genuinely different design directions and compositions, explore components and interactions, build and inspect interactive prototypes, refine with my feedback, and lock approved designs. Preserve our Modern Organic / Digital Craft system, exact assets and approved V22 Worker Home and V4 E Adaptive Craft Explore references. Reuse the design language without forcing all screens to look like Home.
>
> Work in parallel: you and I design the next screen family while Codex implements previously approved designs from pinned handoffs on separate branches. Do not wait for Codex or repeatedly polish tiny details yourself. Keep prototype development and integration into my actual app separate. Work in meaningful batches; do not redesign locked work or claim verification without evidence.
>
> Resume W03 Opportunity Details & Application at docs/screens/worker-opportunity.md. We just discussed Adaptive Focus Reader + Progressive Application, with concept C recommended but not yet approved. Continue that product/UX discussion; do not restart Home or Explore, or jump to visual implementation before consequential decisions. Check actual latest status and report blockers briefly. Update the repository's specs, decisions, progress and handoffs whenever we reach a meaningful milestone. Keep confidential production source and data out of the public design repository.

## Source of truth and usage

- Read [CONTEXT.md](CONTEXT.md) and [PROGRESS.md](PROGRESS.md) before deciding which screen to work on. Screen order, Codex task status and actual app access can change.
- Read [WORKFLOW.md](WORKFLOW.md) for the original creative method, product-led approach and parallel delivery protocol.
- [HANDOFFS.md](HANDOFFS.md) is the implementation queue; do not assume a task has been launched just because it is prepared.
- [PRODUCT.md](PRODUCT.md), [UX.md](UX.md), [DESIGN.md](DESIGN.md), [COMPONENTS.md](COMPONENTS.md), [DECISIONS.md](DECISIONS.md) and the [docs index](docs/README.md) preserve the product and design contracts.
- Approved Worker Home V22 remains at references/worker-home-v22/app.html with the historical design register and wrapper. Do not modify those files.
- The intended role of a new design chat is creative/product leadership and review, not taking over an active Codex implementation branch. Codex receives a separate task-specific handoff.
- Earlier source audit is documented in [product alignment](docs/integration/product-alignment.md); original frontend/backend ZIPs could not be reopened in the last W03 discussion. Verify source access when exact contracts matter. Never commit private source archives, secrets or real personal records to this public repository.

Update this prompt if the active branch or the agreed workflow changes.

## Current resume checkpoint — December 6
- Worker Home V22 and Explore V4 E approved/frozen. [Explore reference](references/worker-explore-v4/README.md). W01-P/W02-P ready to assign; launch not confirmed. Production integration and device parity separate.
- W03 initial UX discussion is preserved in [worker-opportunity.md](docs/screens/worker-opportunity.md). Proposed C Adaptive Reader and progressive application; owner has not approved it. Continue here.
- Phone review: https://aduch123.github.io/clickwork-design-system/ (V4 deployment verified); design branch design/w02-explore, preview-only gh-pages. Preserve previous versions; use isolated design branches and sanitized mock data. Owner wants research-led self-critique, genuinely distinct concepts, tiny visual/motion details and efficient meaningful batches, not generic polish or repeated progress-only replies.

## Latest resume checkpoint — December 6 (supersedes earlier W03 discussion above)
W01 Home V22, W02 Explore V4 E, W03 Job Details V5 visually approved/frozen. Exact W03 reference references/worker-opportunity-v5/index.html; both uploaded app snapshots were directly reopened for audit. W03 technical gap analysis at docs/integration/w03-gap-analysis.md; W03-P ready to assign at handoffs/W03-opportunity.md, not launched; W03-I production integration gated. W01-P and W02-P ready/not launched unless owner confirms otherwise. Next independent design W04 My Work & application tracking; inspect real unified/legacy recruitment, short-work interactions and offers before designing. Preserve all locked references and separate production decisions. Do not assume source ZIP access in a new chat.
