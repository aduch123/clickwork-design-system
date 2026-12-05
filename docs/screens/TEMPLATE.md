# Screen specification template

Status: Proposed / Direction approved / Design approved / Implemented / Verified / Production-integrated / Deferred-blocked. Record each separately with date, source version, evidence and approval; do not mark unknown facts complete.

## Purpose and scope
Stable screen/family ID, workspace/actor, goal, entry/exit, primary task, secondary tasks, non-goals, dependencies and source evidence.

## Content and composition
Ordered sections with required/optional fields, exact copy or localization keys, data provenance, layout and constraints, component contracts, tokens, art assets/rights, responsive differences. Include rendered reference or exact approved source.

## Actions and state machine
Trigger → preconditions/permissions → route/state change → feedback → success/error/empty/loading/disabled → cancel/back/retry/undo/confirmation → persistence/server side effects. Separate prototype mocks from production. Document focus and scroll restoration, keyboard, gestures, motion durations/easing and reduced-motion. Never introduce consequential actions without visible explicit confirmation where required.

## State matrix
Default, no/missing/long data, many items, loading/cache, offline/error/retry, validation, permission/expired/disabled, language/large text, compact/tablet/landscape, reduced motion; identify applicable cases, not invented data.

## Acceptance and handoff
Exact visual/behavior expectations, focused tests and evidence, actual app/API dependencies, unresolved decisions, approval and implementation commit, known gaps and next task. Link current progress and decision record. A green build is not visual acceptance.
