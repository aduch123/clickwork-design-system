# Actual application context — recovered audit and verification gap

## Source/evidence
The December 4 original planning discussion described an existing frontend and nearly complete backend. Recovered historical audit reported Flutter / Riverpod / GoRouter / Dio (524 Dart files) and Spring Boot / Java 25 / Spring Modulith / PostgreSQL / Redis (111 controllers). Counts and versions are historical conversation findings, not live verification. December 5 connected GitHub search for ClickWork returned only aduch123/clickwork-design-system (public). No separate production repository identifiers, branch or source contents were recovered. Do not invent them or copy internal/private data into the public design repo.

| Area | Historical knowledge | Required live evidence |
|---|---|---|
| Flutter frontend | Riverpod, GoRouter, Dio; existing UI needing redesign | Repo/ref/commit, pubspec, feature/module tree, routes, provider/network conventions, theme and localization, tests |
| Backend | Spring Boot, Java 25, Modulith, PostgreSQL, Redis | Repo/ref/commit, build manifest, module boundaries, API schemas/controllers, DTOs, services, authorization and lifecycle |
| Marketplace | Worker and individual/company employer contexts, employment categories, recruitment pipelines, teams, trust checks, credits/wallets | Actual domain model, feature availability, status transitions, permission matrix, release scope |
| Scope exclusions | Payroll, escrow, attendance, project supervision excluded in historical release discussion | Confirm latest scope, reconcile older briefs |
| Real integration | No production files modified by design repo | Select actual package pin, adapter strategy, rollout/test and rollback |

## Read-only audit checklist
1. Establish exact source identifiers, access and commit baseline. Inspect README/docs, manifests, routing/module tree, API contract documents/tests; avoid secrets/env/real user records.
2. Produce actor/role/permission map (worker, individual employer, company member/admin roles only as verified), authentication/onboarding/workspace switching and organization membership paths.
3. Inventory actual Flutter routes/screens and backend capabilities; trace every important action to request/response schema, validation, authorization, errors and status changes. Distinguish implemented, missing, backend-only, frontend-only and scope deferred.
4. Trace job category schema, publishing/lifecycle, query/filter/pagination, compensation/identity, saved/preferences/report, application/shortlist/interview/offer/invitation/notification, credit/wallet/trust only as actual contracts confirm.
5. Map existing app data/models to shared UI view models; record where existing flow can be improved, necessary backend changes with rationale, and approval before changing business rules.
6. Update PRODUCT.md, UX.md and screens/INVENTORY.md with nonconfidential evidence. Keep sensitive internals in authorized private location, link only safe references. No fabricated endpoints or state enum names.

## Separation of responsibilities
Design package renders UI and accepts presentation models/callbacks. Actual app owns real navigation, Riverpod session/providers, API calls (Dio if confirmed), permissions, persistence, server data and error handling. Backend remains authoritative for recruitment, job eligibility, money, trust and authorization. Demo clock, fixtures, session-only ranking and fake actions must never be promoted as business implementation. See [prototype handoff](../prototype-handoff.md).

## Planned source intake
Owner intends to supply two sanitized ZIPs (actual Flutter frontend and Spring Boot backend). Await actual accessible bytes, identify revision/provenance if supplied, inspect source read-only and separate confirmed as-is implementation from proposed redesign. Do not treat backend constraints as design constraints by default; document required API/data/permission/lifecycle changes and get approval before consequential implementation. Keep archives, private source and sensitive data outside this public design repository; publish only safe summarized evidence. Record unverified areas explicitly.

## Source intake update — December 6, 2026
Both actual application ZIP snapshots were supplied by the owner and inspected read-only. This supersedes the historical access-blocked statements above for this session, not future access guarantees. The product brief, existing mobile/backend implementation and documented release gates were cross-checked against the source for key discovery, workspace, posting and recruitment capabilities. A detailed owner-side audit was delivered separately; private source, internal endpoint inventories, sensitive commercial/security details and archives are not copied into this public repository. [Product alignment notes](product-alignment.md) preserve safe design-relevant conclusions. No production source edits, test reruns, deployment or provider verification. Git revision of the supplied snapshots was not established. Feature-specific source review remains required before implementation; reattach or grant authorized access to actual codebases if a future chat cannot access them.
