# W01-P — Codex handoff: Worker Home prototype

Status: Ready to assign (not launched).
Task type: Flutter prototype completion and acceptance preparation, NOT actual application integration.
Approved reference: Worker Home V22, references/worker-home-v22/app.html and index.html, original asset bytes, DESIGN-REGISTER.md. Design owner already approved HTML V22; Flutter visual/functional acceptance pending.
Pinned base: aduch123/clickwork-design-system commit 35f53ba2131c760079c183f3ad5fc175ce8a6bf6, feat/flutter-foundation (context consolidation). Use current descendant containing this handoff and verify no conflicting changes; branch from that checkpoint, suggested impl/w01-home-review. Latest verified UI implementation 32c2adf285f8b9ace5691122bc094e80a5efecb2, CI 47491717541. Do not restart or reimplement existing port.

## Read
CONTEXT.md, AGENTS.md, WORKFLOW.md, PROGRESS.md, PRODUCT.md; docs/screens/worker-home.md, DESIGN.md, COMPONENTS.md, docs/components.md, docs/interaction.md, docs/interaction-contracts.md, docs/motion.md, docs/responsive.md, docs/accessibility.md, docs/localization.md, docs/testing.md, docs/v22-parity-register.md. Exact frozen executable reference controls fidelity, not rounded summaries.

## Required scope
Worker Home from Connection splash through complete Home scroll, priority deck, Open Glyphs discovery/intents, Agenda, Organic Fold recommendations and Floating Pill. Linked Focus Reader, contextual sheets, recruitment response/reschedule/withdraw, save/hide/restore/report/share, search routing and local profile preference; all supporting destinations remain functional previews only. Reuse packages/clickwork_ui and apps/playground. Compare the actual latest build against V22; fix significant visual, motion, responsive or behavioral discrepancies in a consolidated batch. Maintain precise approved geometry, assets, typography, copy, interaction and motion; no redesign or new features. Prioritize broken flows, clipping, gestures, focus, state restoration, loading, data scenarios and obvious visual differences. Address known native date input and deterministic splash comparison gap where practical; disclose unresolved gaps instead of treating approximations as parity. Don't spend a separate chat/commit on every minor pixel. Do not block independent design work while this task runs.

## Verification / deliverable
- Read-only inspect reference and current port; identify real differences before changes.
- Run python3 tools/generate_tokens.py --check; python3 tools/prepare_fonts.py; from apps/playground run flutter pub get, flutter analyze, flutter test, flutter build web --release --no-web-resources-cdn. Analyze shared package too.
- Use tools/compare_v22.py as documented in docs/testing.md; matched viewport/font comparison, quick capture and one consolidated full review where feasible. Preserve screenshots and actual timing diagnostics; no fabricated native or visual approval.
- Exercise standard and exceptional scenarios, keyboard/focus/Escape/back, locale, text scale, reduced motion, phone/tablet, navigation, swipe, recruitment and cache/offline. Add focused regressions for changed behavior.
- Deliver a reviewable commit/PR on task branch, screenshot/build evidence and concise list of changes, measured remaining differences, failures/limits and next work. Record results here on task branch. Owner/design gives acceptance. Never modify historical references, force-push active design branch, merge main or edit actual product repo from this task.
- If a required environment/tool unavailable, report exact blocker and complete independent source fixes; don't claim passed checks.

## Result
Not yet started. Codex to fill actual branch, commit/PR, evidence, remaining gaps and review status.
