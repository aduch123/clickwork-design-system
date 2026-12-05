# ClickWork Design System

**Start here: [CONTEXT.md](CONTEXT.md).** Starting a new ChatGPT conversation? Copy the [new-chat prompt](NEW-CHAT.md). This repository is the persistent project knowledge base and reusable Flutter prototype for the full ClickWork redesign. Current task/status: [PROGRESS.md](PROGRESS.md). Product: [PRODUCT.md](PRODUCT.md). UX: [UX.md](UX.md). Design: [DESIGN.md](DESIGN.md). Components: [COMPONENTS.md](COMPONENTS.md). Workflow: [WORKFLOW.md](WORKFLOW.md). Decisions: [DECISIONS.md](DECISIONS.md). All agents follow [AGENTS.md](AGENTS.md).

Approved Worker Home V22 is immutable: open [references/worker-home-v22/index.html](references/worker-home-v22/index.html); app.html is canonical inner source. Active implementation/docs branch feat/flutter-foundation. Main is older reference baseline. The Flutter port is a review candidate, not a pixel-perfect sign-off or production app. Supporting screens are previews, not final approved designs. The actual application is separate; no production files modified. See [docs index](docs/README.md), [screen inventory](docs/screens/INVENTORY.md), [application context](docs/integration/application-context.md), [handoff](docs/prototype-handoff.md).

## Run the Flutter prototype
Pinned initial Flutter 3.44.8 / Dart 3.12.2. Shared presentation widgets/assets in packages/clickwork_ui; sample state in apps/playground.
```bash
python3 tools/generate_tokens.py --check
python3 tools/prepare_fonts.py
cd apps/playground
flutter pub get
flutter analyze
flutter test
flutter build web --release --no-web-resources-cdn
python3 -m http.server 8081 --directory build/web
```
Open http://localhost:8081, or use flutter run -d chrome for debug. Fonts/licenses prepared locally from pinned sources, not committed. No backend/emulator required for web review. CI creates artifacts, does not publish automatically. Quick comparison on routine CI, full manual acceptance separately. Refer to PROGRESS.md for current verified run. Do not publish private product data, alter frozen references, or merge/tag as approved without owner acceptance.

## Parallel design and implementation
Read [HANDOFFS.md](HANDOFFS.md) for the Codex queue and [W01 handoff](handoffs/W01-home.md). Owner + ChatGPT continue next screen design while Codex works independently on approved screen groups. Prototype and actual-app integration are separate task types; use isolated branches/worktrees and review pinned references.
