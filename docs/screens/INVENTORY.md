# Screen and journey inventory — working map

Status is about design approval separately from implementation. This is a grounded initial inventory, not an exhaustive verified production route count. Proposed families are planning candidates derived from December product scope; exact screens, routes, permissions and release priority depend on actual repo audit. Home V22 and Worker Explore V4 E are final design approvals; implementation acceptance is separate. Reusable contextual flows specified by Home remain scoped to that reference. 

| ID / family | Primary purpose and views/states to plan | Status |
|---|---|---|
| W01 Worker Home | Splash/arrival, header/search, priority deck, discovery, Agenda, feed, dock, all V22 scenarios | Design approved; Flutter implemented; acceptance pending |
| W02 Explore | Query/type/intent results, refine/clear, empty/error, job detail entry | V4 E design approved; Flutter handoff ready, implementation pending |
| W03 Opportunity detail & application | Focus Reader, context actions, eligibility, application steps/confirmation, expired/private/unknown-pay states | V22 linked flow baseline; [W03 discovery started](worker-opportunity.md), direction proposed |
| W04 My Work | Saved jobs, application/engagement overview, activity/journeys | Supporting preview; final structure pending |
| W05 Recruitment | Invitation, application updates, interview scheduling, confirmation/reschedule/withdraw, offer terms, confirmation/outcome | V22 mock flows approved for Home; full product lifecycle requires audit |
| W06 Worker Profile | Identity/preferences/occupation, language, settings, privacy | Supporting preview; actual edit/profile scope pending |
| W07 Messages/notifications | Notification entry, read state, activity routing; messaging only if actual release scope confirmed | Notification sheet V22; Messages placeholder |
| E01 Employer workspace Home | Appropriate dashboard/work queues for individual/company | Proposed family, not visual approval |
| E02 Vacancy management | List/drafts, creation/validation, preview/publish, edit/close/expiry | Proposed; exact types/status/actions require audit |
| E03 Candidates | Applicant queue, candidate detail, filtering and decisions | Proposed; permissions/lifecycle unknown |
| E04 Recruitment management | Pipeline, interview scheduling/changes, invitation/offer handling, outcomes | Proposed; real contract required |
| E05 Company/team | Organization, team members/roles/invitations and permissions | Proposed; exact roles/actions require audit |
| E06 Credits/wallet/trust | Employer commercial/trust capabilities reported in historical audit | Blocked on release scope/contracts; not payroll/escrow |
| S01 Authentication | Sign-in/up, verification/recovery/validation/blocked states | Proposed; older brief not current verified spec |
| S02 Onboarding | Role/workspace setup, worker/employer/company profile setup | Proposed; actual rules pending |
| S03 Shared account/workspace | Switch worker/individual/company, language, location, settings, privacy/help | Some V22 sheets approved; complete shared flows pending |
| S04 Global resilience | Loading/offline/cache/retry, empty/long data, unauthorized, validation, accessibility/reduced motion | V22 pattern foundation; apply content-driven in future |
| S05 Trust and reporting | Job report reason/confirmation, identity/trust, support as allowed | Local V22 report; real release contracts pending |

## Planning sequence
Flagship acceptance and live audit first. Explore is the suggested next group from migration plan; worker discovery-to-recruitment then related employer flows and shared onboarding/settings can be prioritized once dependencies are known. Confirm consequential ordering with owner. Design one screen family at a time with [TEMPLATE.md](TEMPLATE.md). Never make supporting preview routes into canonical designs by default.

## Source intake correction — December 6
Both codebase snapshots were inspected. The family inventory remains a planning map, not an exact production screen count. W07 messaging is a real product feature; its V22 destination remains a placeholder only in that prototype. E06 credits and trust have real source surfaces, while live activation and exact commercial terms require verification. S01–S03 have existing entry, account recovery, role setup, workspace and profile/company flows; do not mark them absent merely because visual redesign is pending. Extend recruitment families to include hire acknowledgment/correction, outcomes, work evidence/reviews and dispute states as appropriate. Consider staff/support and legacy compatibility surfaces separately with owner scope decisions. See [alignment notes](../integration/product-alignment.md). Full detailed private source inventory is retained owner-side. No new final screen approvals.

W02 Explore: Adaptive Discovery + Living Marketplace UX direction agreed December 6. [Screen specification](worker-explore.md) captures the working direction and open decisions; final visual design remains pending.

Current: W02 V4 E final design approved; W02-P queued. W03 detail/application is suggested next discovery/design family. Earlier W02 pending notes superseded.
