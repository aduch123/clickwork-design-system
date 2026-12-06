# Operating workflow — design to actual application

Adapted from the owner's December 4 AI-Assisted UI Design Workflow v1.1 and subsequent ClickWork decisions. Creative collaboration, not a rigid checklist. Deliver distinct usable interfaces efficiently; do not spend days repeating a single screen or implementing the same app twice.

## Stages
| Stage | Required outcome |
|---|---|
| Product discovery | Brief, actors, release scope, constraints, actual framework, success criteria; distinguish facts, proposals and gaps |
| UX architecture | Screen inventory, user flows, priority, content/action plan and backend dependencies |
| Visual research | Small curated reference set with analysis, saved exact sources and rights; not blind copying |
| Art direction | Distinct meaningful alternatives, choose and record direction; only reopen if justified |
| System | Reusable semantic tokens, component anatomy/variants, icons, assets, motion and states |
| Flagship | Worker Home V22 is already approved; complete native Flutter translation without redesign |
| Incremental screen groups | Define content and interaction → explore uncertain design → implement in Flutter with mocks → render/review/refine → approve |
| Design audit | Verify complete journeys and states, geometry, responsiveness, accessibility, locale, feasibility and licensing; consolidate polish |
| Integration | Separate phase: integrate approved Flutter UI into actual project; real contracts, auth, state, routing, data and persistence |
| Release QA | Device/locale/accessibility tests, API correctness, failure recovery and handoff |

## Medium choices
Image generation is directional, not exact editable implementation. Analyze inspiration; preserve approved assets and use exact source paths, custom paint or vectors for geometry. Original Home was refined in interactive HTML/CSS/JS; frozen V22 remains its authority. Owner later approved Flutter as reusable implementation/prototyping framework after successful feasibility PoC. For future screens use Flutter directly with mocks when efficient; lightweight HTML/SVG studies only where they unlock a design/motion decision. Figma optional for genuine collaborative/editable handoff value, not a mandatory second implementation. Do not claim that an image concept is a final screen.

## Delivery cadence (accepted acceleration)
- Work in meaningful screen/flow batches, not one tiny visual correction per chat. Keep quality and reference fidelity; do not waive important functionality or visible fidelity.
- Ask for approval on consequential creative/product choices; make reversible, low-impact refinements independently and record them. Do not silently change locked designs. Show actual rendered work when review depends on appearance.
- Keep routine CI quick (analyze, tests, release, quick comparison). Run full acceptance comparisons as a consolidated review; don't poll repeatedly or delay independent work waiting for CI. Do not hide failed tests. Record actual evidence and known gaps.
- Plan the next screen group based on product dependencies and owner priorities. Don't invent an approved screen order. Supporting previews are not final screens.
- Keep prototype/UI package separate from actual-app integration. Do not introduce production APIs or actual user data into playground.

## Durable records and status vocabulary
Use Proposed → Direction approved → Design approved → Implemented → Verified → Production-integrated, or Deferred/blocked with reason. These are separate assertions: a design may be approved and implementation still not accepted; CI passing is narrower than visual/functional verification. Record source/version, decision owner/date, rejected alternatives if actually known, evidence, known differences, dependencies and next task. Preserve frozen historical references; update current status documents rather than modifying archived wording.

Every new screen should start from [screen template](docs/screens/TEMPLATE.md). Update [PROGRESS.md](PROGRESS.md), relevant specs and decision log in the same meaningful change. A future conversation must be able to pick up from repository alone. Never promise background execution or fabricate access/results.

## Parallel design and implementation (owner direction, December 5)

Two concurrent workstreams: owner + ChatGPT lead product/UX/art direction, design exploration, approval and specification; Codex implements approved screen groups, tests, debugs and prepares integration. Do not wait for Codex to finish one group before designing the next. Use [HANDOFFS.md](HANDOFFS.md) as the shared queue. This is a division of work, not permission for either agent to redesign locked material or silently modify production contracts.

- **Design stream:** freeze a reviewed design reference and screen spec, identify reusable components, states, interactions, dependencies and acceptance tests; publish a handoff task with a commit/reference pin. Then proceed to the next design group. Draft/experiment changes remain isolated from implementation.
- **Implementation stream:** Codex reads the pinned handoff and relevant context, works in its own branch/worktree, reuses existing Flutter source, reports actual verification and opens a reviewable PR or supplies commit/diff. It must not rebuild an existing port from scratch, make independent visual decisions, change global tokens without review, or wait on unrelated design work. Scope questions and blockers go back to design/owner.
- **Review:** owner + design stream compare result to approved source, batch meaningful discrepancies, approve or return targeted changes. Green CI alone is not design approval. Review tasks asynchronously in the sense of independent user-controlled sessions; neither chat claims to run or monitor Codex automatically.
- **Production integration:** a separate task type per approved feature group; Codex may integrate finished, accepted Flutter UI while design continues on later groups, if owner authorizes the actual app target and source/contracts are available. Until then implement/review prototype only. Keep fake state out of production. Do not assume actual app access from design repository access.

Branch coordination: use current feat/flutter-foundation as base until owner accepts merge; Codex creates a task-specific branch (e.g. impl/w01-home-review), design creates design/w02-explore or another scoped branch. Separate clones/worktrees when working locally, no simultaneous writes to same checkout. Freeze references by commit, not mutable branch names; before PR reconcile shared API/token changes with owner; merge/rebase deliberately, no force-push or overwriting newer work. Task reports belong in the task file on Codex branch; shared queue/PROGRESS reconciled by design/owner after review. Keep public repo free of private app details.

## Product-led redesign, not backend-led restyling

Owner reaffirmed December 5 that the two existing codebases are inputs to discovery, not limits on product/UX design. Original December 4 instruction allowed backend changes when influential to experience. For each screen group, first understand existing functionality and authoritative rules, then ask what the ideal user journey should be. Do not simply reproduce current endpoints or route hierarchy. Explore materially different product/UX options, including changes to feature semantics and lifecycle, when they improve the experience. Preserve approved release exclusions unless explicitly reconsidered. Separate existing verified facts, approved new experience, proposals, assumptions and unresolved contracts. For a proposed change, record user problem, expected benefit, UX state/flow, existing support, required backend/data/permission changes, migration impact and owner decision. Code audit identifies gaps; it does not veto creativity. Do not implement speculative backend changes without approval.

Original Home method: compare genuinely different compositions (Editorial Marketplace, Immersive Workspace, Bento Architecture, Contemporary Marketplace); challenge the baseline hierarchy, placement of activity, listing-first versus priority-led discovery and modularity. Use images as direction studies only. Choose useful elements individually, refine real interactive geometry/behavior in a runnable prototype, compare actual render, and lock approved results. Then explore signature components and interaction alternatives, select, refine, integrate and test exceptional states. Modern Organic + Digital Craft, Sculptural Spotlight, Open Glyphs, Agenda, Organic Fold, Floating Pill and the eight interaction systems are outcomes of this process, not templates requiring every future screen to have identical structure. For future groups the approved Flutter-first direction still applies; scoped HTML/CSS/JS studies are appropriate when they speed creative exploration or exact interaction decisions. Codex receives only approved design handoffs; owner and design stream remain responsible for creative/product choices.

## Mobile review — public preview approved
Owner chose interactive HTML creative experiments and GitHub Pages for phone review. Maintain HTML experiments on separate design branches, publish only sanitized static mock preview files via dedicated `gh-pages` branch, no actual app source or sensitive data. Never publish unrelated repo content. After approval freeze reference and hand off to Codex for Flutter; do not redesign locked Home or force HTML for every future screen. GitHub Pages must be enabled by owner in repository settings if connector cannot change them; verify successful publication before claiming URL is live.
