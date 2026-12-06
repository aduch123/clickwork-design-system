# Product brief — ClickWork

## Confirmed purpose and design goal
ClickWork is an existing Ethiopian employment/recruitment marketplace. Redesign the actual product's UI, UX and interactions; preserve working business capabilities while improving the experience. The original frontend and largely developed backend predate the design repository. The owner allows rethinking workflows and proposing necessary backend changes, not inventing a different product. Design work spans worker and employer contexts; Worker Home is the flagship design foundation, not the total release scope.

## Product roles and capabilities
| Area | Recovered scope | Design/contract status |
|---|---|---|
| Worker | Discover opportunities, filter/search, inspect details, save and manage preferences, track recruitment, respond to interviews/invitations/offers, profile | Home and linked local flows specified by V22; remaining destinations need design and real contract audit |
| Individual employer | Employer workspace, create/manage vacancies and recruitment | Recovered scope, screen and permission details not yet audited |
| Company employer | Company workspace, teams and recruitment pipelines | Recovered scope, membership/authorization/management details not verified |
| Shared account | Workspace switching, authentication, onboarding, language, notifications, trust/safety | Some Home entry points specified; full flows pending |
| Commercial/trust functions | Credits/wallets and trust checks reported in original December application audit | Verify real contracts and release priority before design; no monetary flow or trust-check implementation authorized by prototype |
| Employment categories | Regular employment, daily work, project work, recurring work | V22 worker discovery and unified card family; real category schema, compensation units and conditions to verify |

Release exclusions recovered from the December planning discussion: payroll, escrow, attendance and project supervision were outside documented release scope. Do not confuse employment compensation information with payment processing. An older October brief had different exclusions (payments, ratings, chat, identity verification); do not promote those older statements to current release decisions without reconciling the December audit. Messages destination is a V22 supporting preview only; its production scope is unresolved.

## Known business/UX rules
- Offer, invitation, interview and ordinary recommendation are distinct kinds. Use eligibility and time remaining for priority; do not fabricate a recommendation score for display. Prototype scoring is provisional, backend policy unverified.
- No invented job data, employer identity, trust badge, compensation or recruitment status. Missing compensation is unknown, not zero. Privacy-hidden identity is different from missing branding. Display currency and unit only when known.
- Hide excludes discovery/spotlight, but preserves saved records; lowering preference affects For you, not Latest. Expired jobs leave active discovery, remain accessible in saved history with closed label. Incomplete profile does not block browsing.
- Recruitment: explicit consequential confirmation; no real response in mock. Pending reschedule preserves existing appointment; withdrawal restores previously confirmed attendance where applicable. Offer/invitation resolution updates the demo activity and eligibility.
- Locale: English/Amharic, Gregorian date and EAT in approved preview, ETB/ብር presentation. Confirm actual app localization and API timestamps before production.

## Success and priorities
1. Establish a cohesive, distinctive, accessible and reusable design foundation in Flutter using the approved Home as the benchmark.
2. Complete product journeys and screen families, not only attractive primary destinations. Review screen content and interactions with the owner before locking design.
3. Integrate approved UI into the existing app as a separate phase, preserving authorization, state, data and business rules; propose backend changes only when justified.
4. Validate actual devices, locale, error/empty states, responsive behavior and production data; avoid redundant implementations and exhaustive QA on every minor edit.

## Evidence limits
Recovered from original December 4 planning context and the frozen V22 register; current design repo inspected on December 5, 2026. Exact production repo names/branches, schema, lifecycle enums, auth/roles, payment/trust contracts and release list are not currently verifiable. See [application context](docs/integration/application-context.md). Do not treat provisional screen inventory as approved business requirements.

## Product improvement authority
The owner explicitly reaffirmed that design may rethink features, navigation, employment and recruitment flows rather than being restricted to the current backend. Existing frontend/backend source should establish what is real today, not define the desired future experience. New requirements remain proposals until approved; document what backend changes they would require and preserve data integrity, authorization and release constraints. Examples from approved V22 direction include mixed priority item types, stable selection/eligibility, direct Explore, compact nonduplicate Agenda, contextual recruitment journeys and local preferences. These are design contracts, not evidence of implemented production APIs. See WORKFLOW.md for the improvement and approval process.

## December 6 source review
The owner supplied both application snapshots; key product model and source surfaces were reviewed. The older evidence-limits statements refer to the previous pre-upload checkpoint. See [product alignment](docs/integration/product-alignment.md). Recurring work is a scheduling dimension, not a fourth exclusive storage type; approved discovery shortcuts may overlap. Existing product includes messaging, adaptive posting, unified/legacy recruitment, company/team scopes, outcomes/reputation and platform credits. Preserve the distinction between actual capabilities, previously accepted product rules, proposed redesigns and release gates. No new business-rule or screen approvals resulted from the audit.

## Proposed opportunity content model — W03 V4 (not frozen)
Product-led listings should explain job/employer identity, duties/deliverables, required and preferred skills, pay amount/basis/timing/method and conditions, schedule/contract, relevant benefits, work environment/resources, application requirements and employer-stated next steps. Shift-specific clothing, physical demands, breaks and cancellation; project scope/acceptance/revisions/payment terms; recurring availability and missed shifts; regular contract/probation and development. Missing data must remain unknown, never fabricated. All new fields require source gap analysis and employer-side input/validation. Employer-described hiring stages are not necessarily platform states. Payment terms are descriptions, not payroll/escrow. Worker-paid application credit policy remains open for separate ethical/legal review. See W03 V4 CONTENT-V4.md for candidate details. No API or product scope change approved solely by this note.
