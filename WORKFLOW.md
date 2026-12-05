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
