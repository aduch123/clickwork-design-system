# Flutter migration and delivery plan

Original decisions: immutable Worker Home V22 HTML source; Flutter shared UI and web playground accepted after feasibility PoC; actual app integration separate. See [WORKFLOW.md](../WORKFLOW.md) for whole-product process.

1. Design reference, tokens, shared package, playground and quick/full CI: established.
2. Worker Home translation and local flows: implemented; routine CI passed at last recorded head. Exact visual/motion parity and native acceptance still open. See [PROGRESS.md](../PROGRESS.md).
3. Consolidated review and meaningful corrections, not tiny repeated iterations. Keep approved reference unchanged; explicit user acceptance before calling Flutter canonical. No automatic merge/tag.
4. Audit actual application and scope in parallel; plan remaining screen families. Explore is suggested next based on prior migration sequence, not a locked whole-product order. Design directly in Flutter with mocks when efficient; use HTML only for targeted exploration, not default duplicate apps.
5. Reuse approved shared UI, confirm screen content and interactions, record separate approvals, implement states and accessibility.
6. Integrate into actual Flutter app in a distinct phase, after inspecting production architecture and contracts. Use package pin, model/callback adapters and real providers/services; no playground fake business rules.
7. Native/device/locale/backend QA and review, versioned handoff and safe rollout.

Keep [prototype-handoff](prototype-handoff.md), [application-context](integration/application-context.md), [screen inventory](screens/INVENTORY.md), decisions and PROGRESS.md current.
