# ClickWork Design System

Approved baseline: Worker Home V22. This repository starts with its immutable HTML design and QA evidence, plus standardized design docs and reference tokens. The shared Flutter migration lives on `feat/flutter-foundation` until verified. The HTML reference remains the fidelity source until Flutter parity is explicitly approved.

- Open `references/worker-home-v22/index.html` for the approved prototype.
- Read [design documentation](docs/README.md), [migration plan](docs/migration.md) and `AGENTS.md` before changing components.
- Use feature branches, reviewed PRs and test evidence. No production mobile/backend files have been modified.
- `feat/flutter-foundation` contains the preliminary Flutter package, playground and CI. See its README for run instructions.

The initial design reference and docs are approved-direction material; the repository structure and automated checks are proposed implementation choices.

## Run the Flutter foundation (this branch)

This branch contains the integrated Worker Home Flutter prototype, local sample journeys, shared UI package and device switcher. It is a delivery candidate, not a production app or an approved pixel-perfect replacement for V22. See [prototype handoff](docs/prototype-handoff.md) for scope, current checks and integration boundaries. Shared widgets and four logo assets reside in `packages/clickwork_ui`. Use Flutter 3.44.8 / Dart 3.12.2.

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

Open http://localhost:8081 in Chrome. Stop the server before restarting. For debug, use `flutter run -d chrome` when the debug service works. No backend/emulator needed.

Initial foundation CI passed (run 47403422907); subsequent changes require their own successful run. CI creates an artifact only, no public hosting. Commit the playground's generated pubspec.lock after the first successful resolution to pin dependencies. A Flutter build/analyzer/test run is required for the new package boundaries. The four patched tests passed in initial foundation CI. Font binaries are not committed: run the pinned font preparation script before pub get/build. Colors and typography role metrics are generated; remaining tokens describe reference targets. The app still has PoC approximations and mock actions, not parity with V22. Do not merge until validated and document the result.
