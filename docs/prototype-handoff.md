# Worker Home prototype — delivery and integration handoff

## Scope
Frozen HTML V22 is the only approved design source. This Flutter prototype demonstrates Worker Home from splash through spotlight, discovery, Agenda, feed and floating navigation, including contextual sheets and Focus Reader. Supporting Explore, My work, Messages and Profile destinations are interaction previews only, not approved new designs. No production login, application submission, network calls or personal records belong here.

## Run the review build
From repository root:
```bash
python3 tools/prepare_fonts.py
cd apps/playground
flutter pub get
flutter run -d chrome
```
For a stable release preview use `flutter build web --release --no-web-resources-cdn` and `python3 -m http.server 8081 --directory build/web`. CI supplies clickwork-flutter-web and comparison artifacts. Last confirmed green implementation run before documentation consolidation: 47491717541, commit 32c2adf. Recheck the current head.

## Consolidated acceptance
- Smoke review splash and header; all mixed spotlight states and deck navigation.
- Explore by type, intent and query; save/remove, hide/restore, report/share sample actions; open Reader.
- Confirm interview, request/withdraw reschedule, resolve offer/invitation; verify resulting Agenda/deck.
- Review phone/tablet, English/Amharic, large text, reduced motion, empty/expired/profile/busy/offline states.
- Fix broken flows, clipping, crashes and clear visual departures first. Compare remaining fine detail against V22 in one batch. Exact native date picker and deterministic splash frame checks remain unverified; they are not silently approved.
- Keep the reference immutable and obtain user acceptance before calling Flutter the canonical port.

## Next phase: integration into the actual Flutter app
1. Inspect the actual app repository: Flutter/Dart versions, module structure, navigation, state management, models, theme, assets and tests. Do not assume production APIs.
2. Pin the reviewed clickwork_ui package commit/tag and bring in its fonts/assets through the existing app dependency workflow. Reconcile theme and routing deliberately.
3. Map production models to the shared UI inputs (Opportunity, SpotlightItem, AgendaEntry and explicit view states). Replace playground state and mock callbacks with the app's real providers/services. Keep business rules, permissions, persistence and network logic outside shared UI. The mock ranking and demo dates are not production policy.
4. Compose the existing app's worker Home with the shared widgets. Connect real loading/error/empty state, search, save, recruitment, route actions and localization through actual app contracts. Preserve approved design, not playground controls.
5. Verify on real devices and against real API contracts before replacing the production Home. Retain a rollback path. No actual-app work is performed in this repository.

## Delivery status
Review candidate; last implementation passed routine CI. User visual/functional acceptance pending. No claim of pixel-perfect fidelity. Do not block every small implementation change on full screenshot QA; use a consolidated review before acceptance.

Production repo discovery is blocked on verified identifiers/access; consult [application-context.md](integration/application-context.md). Do not invent endpoints or copy playground state.
