# Architecture

One Git repository (observed public on December 5; earlier ADR describes private intent; no secrets or private user records) for approved design specifications, tokens, shared Flutter UI, a browser playground, tests and immutable references. Production Flutter app and Spring Boot backend remain separate. `packages/clickwork_ui` is presentation-only, with package-scoped assets and typed data/callbacks. `apps/playground` owns mock state, preview harness and fixtures. No production API, authentication, secrets, database or analytics in playground. Future production app consumes tagged/validated package commits, adapting its Riverpod/GoRouter models at the boundary. Do not copy simulated ranking or actions into production.

Use path dependencies within this repository to keep setup lightweight. Pin the Flutter toolchain to the user's 3.44.8 / Dart 3.12.2 environment for the first migration. No need for an emulator or Android SDK for web review. Prefer local-resource release previews; optionally publish authenticated previews after deciding access policy. GitHub Actions should test/build but not deploy automatically yet.

`main` is approved reference and documentation. `feat/flutter-foundation` is the active integrated prototype branch; routine CI has passed but user visual/functional acceptance and merge remain pending. Future work follows feature/experiment/fix branches and reviewed merges. Tag approved checkpoints and keep a small decision log. No direct edits to historical references.

Actual application context and audit limits: [integration/application-context.md](integration/application-context.md). Start every new session from [CONTEXT.md](../CONTEXT.md) and [PROGRESS.md](../PROGRESS.md).
