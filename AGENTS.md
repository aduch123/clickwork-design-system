# ClickWork agent contract

## Required onboarding
Before editing, establish repository/branch/head, read CONTEXT.md, PROGRESS.md, WORKFLOW.md, PRODUCT.md and the relevant UX/design/component/screen spec. Load exact V22 source for approved Home details and decisions for locked choices. Read docs/architecture.md and docs/testing.md before implementing or claiming verification. Do not rely on inaccessible previous chat history.

## Rules
- V22 approved Home source is immutable. Preserve original logo, palette, Digital Craft, composition, shapes and eight interaction systems. No new Home design choices without explicit approval. New screen families use shared system with their own appropriate composition and approval.
- User wants speed and complete flows: meaningful batches, no needless micro-iterations or repeated CI polling. Use quick routine checks; consolidate full visual/interaction QA. Report real failures and gaps, never claim pixel perfection from CI.
- Shared package is presentation-only; playground owns mock state. Actual app integration is separate. Do not invent product/domain/API/permissions or production data. Consult integration/application-context.md; unknown requirements stay unknown until verified.
- Reuse widgets/tokens; never edit generated tokens manually. Preserve exact assets. Design screens with mock data, responsiveness, en/am, inclusive semantics, error/empty/loading and reduced motion. Add focused tests.
- Work on active feature/experiment/fix branches; no main merge or tag without approval. Repo observed public; no secrets, private records, private production source, font binaries or generated builds. Do not change visibility without explicit instruction.
- Update PROGRESS.md with meaningful change, verified run/commit, unresolved gaps and exact next task. Update relevant screen/component/interaction specs and DECISIONS.md or ADR for consequential decisions. Keep README/docs index current. Do not alter historical references. Statuses Proposed/Direction approved/Design approved/Implemented/Verified/Production-integrated/Deferred-blocked are separate; never fabricate approvals.

## Concurrent design / Codex implementation
Read HANDOFFS.md and assigned task file. Design stream owns creative decisions and future screen specs; implementation stream owns code for the pinned approved task. Work on isolated task branches/worktrees; do not modify another stream's branch or merge main without approval. Do not rewrite frozen designs or shared tokens to solve a local issue. Report task evidence, deviations and blockers in the task file on your branch; design/owner reconcile the shared queue and PROGRESS at review. Continue independent work instead of waiting for unrelated CI or tasks. Actual application integration requires separate explicit scope and access. Never claim a task is running unless it has actually been started.

## Bootstrap and product-led redesign
[NEW-CHAT.md](NEW-CHAT.md) is the owner-facing design-chat bootstrap. Actually read current repository sources; do not claim access from a link alone. The existing app codebases establish current capabilities, not the ceiling of the redesign. Distinguish current verified behavior from approved target behavior and proposed product/UX/backend improvements; record required contract changes and obtain approval for consequential business-rule changes. Treat missing ZIPs or inaccessible repos as an evidence gap, not permission to guess. Keep private application source and records out of the public design repo. See WORKFLOW.md and PRODUCT.md.

Worker Explore V4 E is also immutable after approval. Use references/worker-explore-v4/index.html (E only, ignore lab controls) for W02-P; W02 mock behavior is not proof of production API support. Follow task handoff; do not change approved reference.
