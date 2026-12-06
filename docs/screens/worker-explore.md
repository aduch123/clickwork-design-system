# W02 Worker Explore — Adaptive Discovery

Status: UX direction agreed by owner in December 6 discussion: Adaptive Discovery, Living Marketplace as default with contextual discovery affordances. Final layout, visual composition, filter interactions and prototype still proposed. No Codex implementation handoff authorized yet.

## Purpose
Help workers find work matching their intent, location, schedule and circumstances. Home prioritizes actionable opportunities; Explore offers deliberate discovery. Avoid a second Home dashboard and unnecessary intermediate screens.

## Agreed direction
Three fluid states, not tabs: open discovery (immediately browsable marketplace), focused search (query/history/suggestions), refined results (visible editable criteria). Direct Home search or shortcut entry opens matching results without repeating discovery. Reuse Organic Fold, Floating Pill and shared visual/motion language; Explore has its own more utilitarian composition. No final visual design approved.

## Proposed next design decisions
- Compact header/location selector, prominent search, quick filters for work type/schedule/workplace/pay, clear result context, feed and sort, existing dock. Candidate For you vs All opportunities view; decide whether personalization belongs in default Explore and how it relates to Home. No extra Spotlight or Agenda.
- Progressive filters: quick dimension controls and a complete refinement sheet; same query state, draft/commit/reset behavior, visible active criteria. Within dimension alternatives may be OR, between dimensions AND, subject to verified backend support or approved API changes. No silently incompatible combinations.
- Search focus should reveal relevant recent searches and useful suggestions, not hide results permanently. Search submit enters results; clearing query/filter preserves independent criteria. Preserve last Explore state on tab reselect; Home shortcuts explicitly change relevant criteria and display inherited state.
- Location scopes: all areas, manual area and near me; permission refusal/unknown origin has manual fallback; nearest sort requires valid origin. Keep remote workplace independent of geographic scope.
- Work today means scheduled today, not posted today; verify/propose schedule-date filter. New this week uses publication time. Recurring is a schedule dimension, not exclusive job type. Daily Work shortcut maps to short-assignment semantics, not all scheduled work. Define exact stable employment and flexible intent criteria before approving.
- Unknown/negotiable/unpaid pay remain distinct; minimum pay must pair with pay period and currency. Do not invent result counts or match scores. Filter availability/capability and zero-match state must be honest.

## Source grounding
Read-only review December 6 of owner-supplied frontend and backend: existing search surface has recent query+filter+area history, mode For you/Browse, scope, workplace/schedule, compensation and publication date, cursor pagination; adaptive backend supports independent work dimensions, mode and newest/nearest sort, scoped geography, category/subcategory, pay constraints. Adaptive backend path is feature-gated. Full multi-select and live result counts not established. Keep precise private contract details in owner-authorized source; see [product alignment](../integration/product-alignment.md). Propose product changes without treating as-is support as a ceiling.

## Next
Discuss content hierarchy, personalization/sort, progressive filters and search state; then explore distinct compositions and interactive behavior. Review with owner, record final specification and freeze reference, then prepare W02 implementation handoff. Codex W01 task can proceed independently if launched. No new code or reference modifications in this decision record.
