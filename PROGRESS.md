# Current project state — December 5, 2026

## Active branch and evidence
- Repository: aduch123/clickwork-design-system; active branch feat/flutter-foundation. Main at af0236148a4b48bd2df6640d1e3cd5c11fe428c0 is older approved reference/docs, not current Flutter work.
- Latest verified implementation before context consolidation: 32c2adf285f8b9ace5691122bc094e80a5efecb2; GitHub Actions run [47491717541](https://github.com/aduch123/clickwork-design-system/actions/runs/47491717541) succeeded (routine build/checks and quick capture). No final user Flutter acceptance.
- This context-consolidation batch is documentation-only. Review branch head and CI independently; do not infer a new check has passed. Full historical evidence in docs/v22-parity-register.md; archived HTML test results do not certify Flutter.
- Previously measured standard phone Home comparison improved >16 RGB delta from 20.53% to 15.73% at bea84b1, mean 20.85 to 14.23; subsequent fixes passed routine CI but no claim of perfect parity. Splash sampling may exclude mistimed frames.

## Project phases
| Area | Status | Next |
|---|---|---|
| Original product/UX discovery | Recovered partial audit | Verify current actual app repositories/contracts and scope |
| Flagship HTML V22 | Design approved | Frozen; no edits |
| Flutter foundation and Worker Home | Implemented, routine CI green at last verified implementation | Consolidated owner review; resolve visible/functional blockers |
| Supporting destinations | Implemented mock navigation only | Design actual screen families after scope audit |
| Remaining worker/employer/shared screen designs | Proposed inventory; not approved | Prioritize with product dependencies and owner |
| Actual app integration | Not started | Inspect real repos, plan adapters and route/state ownership |
| Production QA/release | Not started | Device, accessibility, locale, authorization, contracts and acceptance |

## Existing prototype functionality
Splash, header, notification indicator, mixed deck/ranking and swipe, discovery/search, Agenda, cards/saved, Focus Reader, preference/share/hide/report, recruitment response/confirmation/rescheduling, floating dock/navigation, English/Amharic, mock loading/offline/retry, exceptional scenarios and local profile preference, viewport/text/reduced-motion preview controls. All mock state. Shared widgets in package; host-level Reader/sheet/flow orchestration still in main.dart.

## Open gaps
Exact splash-frame capture and native date/time input, remaining measured fidelity, native touch/keyboard/safe area/accessibility and native-language review, full interaction/device/scenario acceptance, production models/permissions/API audit, all non-Home final designs. Consolidate rather than repeatedly micro-fix. Full gap history in parity register, not current checklist. No production source changes.

## Next work (after knowledge consolidation)
1. Verify production frontend/backend repository access or obtain exact repo identifiers/approved source export from owner; inspect read-only and fill application context and screen inventory with grounded module/routes/API facts. This can run independently of prototype review.
2. Conduct single consolidated Worker Home review using current preview artifact and V22; fix consequential issues in one batch and get owner acceptance. No automatic main merge/tag.
3. Prioritize next screen group (Explore is natural candidate from earlier migration plan, not a locked whole-product order); use agreed Flutter-first reuse workflow and screen template.
4. Later integrate approved UI into actual project following prototype-handoff.md, not by copying mock state.

## Parallel workstream update (December 5)
Owner requested Codex implementation of finished designs while ChatGPT + owner design the next screen. [HANDOFFS.md](HANDOFFS.md) is the task queue. W01 Home prototype review/completion has a ready-to-assign pinned handoff; existing port is substantial and must be reused. It is not assigned/running yet. Design workstream may start Explore discovery/design immediately (suggested next group; owner can choose differently). Do not wait for W01 implementation or full CI. Actual-app integration tasks are separate, blocked until target/authorization/contracts are established, then may proceed feature-by-feature while later designs continue. No production changes or new design approvals in this documentation update.

## Current design-stream starting point
The owner plans to upload sanitized Flutter frontend and Spring Boot backend ZIP codebases for a grounded audit. They have not yet been supplied in this conversation. Review them read-only, establish as-is functionality and constraints, identify product/UX improvements without being limited to current backend behavior, then define the next screen family from real evidence. Preserve creative exploration (alternative compositions, component/interaction experiments, interactive review and explicit approval) while Codex independently works on approved implementation tasks when launched. [NEW-CHAT.md](NEW-CHAT.md) is the durable prompt for new design conversations. This is a documentation-only update; latest verified UI implementation remains the recorded checkpoint. W01-P assignment is ready; no actual Codex launch confirmed. Do not infer new design approvals, actual-app integration or successful tests from this update.

## December 6 — actual codebases received and studied
Owner provided Flutter frontend and Spring Boot backend ZIP snapshots. Read-only initial product/UX audit completed: actual structure, documentation and key discovery/posting/workspace/recruitment contracts reviewed; safe design findings recorded in [product alignment](docs/integration/product-alignment.md). Detailed audit delivered privately; original archives/source not committed. This supersedes waiting-for-ZIPs status. No runtime tests were rerun, snapshot commits not established, and feature-by-feature implementation validation remains pending. Owner wants to discuss next direction after understanding source; do not assume Explore or any other new design is approved. W01 Codex assignment remains ready unless owner confirms launch. Approved V22 and existing Flutter implementation untouched. Next: discuss owner priorities and choose next design group grounded in actual product, not restricted to existing backend.

## Worker Explore direction — December 6
Owner agreed to Adaptive Discovery with Living Marketplace as initial foundation (browse immediately, contextual intent/search/refinement). [W02 screen spec](docs/screens/worker-explore.md) records agreed direction and proposed anatomy/behavior. Final visual design and detailed filter/search interaction decisions remain open. Next design-stream task: settle content hierarchy, browse/search/filter behavior, then explore meaningful visual compositions; no W02 implementation handoff until approval. W01 Codex status remains unconfirmed.

## Explore UX approved for composition exploration
Owner agreed to single adaptive feed (no For you/All opportunities tabs), proposed compact anatomy, progressive filtering and search behavior. See docs/screens/worker-explore.md. Next design task: compare distinct visual compositions, select direction with owner, then refine interactive prototype and precise contracts. No W02 implementation handoff yet; W01 Codex launch remains unconfirmed. Documentation-only; no source/reference modifications.

## W02 Explore V1 experiment / mobile publishing
Owner approved HTML visual exploration and public GitHub Pages preview. Three concepts (Editorial Canvas, Precision Marketplace, Fluid Discovery) built as an interactive derivative of frozen V22, preserving reference files. Design branch `design/w02-explore`, commit a3b9d2710cc53e86af7bafc1b1445d6f8ea0e582, `experiments/worker-explore/index.html` and design register. Preview-only `gh-pages` branch at e369f1e2e88521b52e66f552295c8f5d2007aa36 contains index.html and .nojekyll only. Repository Pages was disabled; connector cannot enable publishing settings. Owner must choose Settings → Pages → Deploy from a branch → gh-pages → /(root) → Save. Expected URL after deployment: https://aduch123.github.io/clickwork-design-system/ (not verified live). New script syntax checked; browser interaction/render, native mobile, new copy localization and publication not yet verified. No live APIs, no new design approval, no actual app or Flutter changes. Next: enable Pages, review all three concepts on phone, select/merge strongest aspects; no Codex W02 implementation assignment before approval.

## Explore V2 — Organic Precision
Owner confirmed V1 GitHub Pages preview works on their phone, and agreed to B-led hybrid Organic Precision (A typography/breathing room, B compact structure, C organic geometry, no large petrol header). Added D to comparison playground, default on new V2 session. Design commit adf748087c1fa4d48f83a9579bbf6bb408998650; gh-pages commit b80caceefebaae9f61fe5a8a395db245d26df70a. Both inline scripts syntax checked. V2 deploy and actual device interactions not yet verified. Next: review D, refine exact visual and interaction details; no final design approval or Flutter handoff.

## W02 Explore V3 interaction refinement
Owner responded positively to V2 and asked to continue, not final freeze. Verified V2 Pages deployment succeeded. V3 D interaction refinement at design commit 839c13470e29a5fdeb815b542576d16f5327a85b; preview commit f376e10dd21ecdd0f19c9faece8cc11bcf9ee3b2. V2 archived at /v2/index.html on gh-pages; A–C selectable. Added sticky control group, contextual intents, explicit focused search submit, scrollable active criteria, draft/reset/cancel/apply filter forms with fixture-derived counts and 180ms feed reveal. Both inline scripts parse, eight isolated filter cases passed; browser/mobile interaction/visual validation and V3 deploy not confirmed. No actual app, backend, or approved Home changes. Next owner review of V3 and focused interaction/visual QA; unresolved exact backend contracts and new localization remain. No W02 Codex handoff.

## W02 Explore V4 — Adaptive Craft
Owner requested critical research and creative/tiny refinements. Reviewed V3 HTML and researched NN/g, Baymard, Apple HIG, WCAG and Indeed (transferable guidance, not local worker validation). E candidate at design commit 0d7ef14635c554e0922e84920d49079459b4d18b; preview ab8faaa77ce9c4c4152f37ab21af7a673909943f. Research and reasoning recorded in experiments/worker-explore/RESEARCH-V4.md on design branch. A–D retained, V3 archived /v3/. Single sticky search row, visible filter count, full active criteria, persistent contextual intents, responsive search suggestions, session-local reusable discovery trails, draft facet counts and targeted empty-state recovery; sample posting age rather than personalized match claims. Asymmetric control geometry and custom empty-state artwork. Both scripts parse and 11 isolated filter/recovery tests pass. Actual browser/device QA, localization, backend semantics and final approval remain pending. No Home reference or production code changed. No W02 implementation handoff. Next compare E with D and validate full journeys, including narrow viewport and keyboard.
