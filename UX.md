# UX architecture — ClickWork

## Information architecture
One account can enter the Worker workspace and employer contexts (individual or company). Worker Home's approved floating dock: Home, Explore, My Work, Messages, Profile. Home surfaces recruitment actions and discovery, not every feature. Worker notifications, location, language and workspace switch are contextual entries. Explore receives applied query/type/intent from Home. My Work surfaces saved opportunities and activity in the prototype; its actual architecture needs design. Employer navigation and admin/team scopes must be derived from real product access rules; do not copy worker tabs to employer by default.

## Screen and flow planning
[Screen inventory](docs/screens/INVENTORY.md) separates approved Home from supporting previews, proposed families, and blocked production mapping. A screen family can contain many views, dialogs, states and routes. Do not infer final count from the number of tabs. Prioritize complete user journeys over isolated mockups. For every family define actor/permissions, goal, entry/exit, content/data source, primary and secondary actions, all states, navigation and focus, responsive/locale/accessibility behavior, component reuse, acceptance and actual API dependencies.

## Known journeys (V22 behavior, not authoritative backend)
| Journey | Entry and route | Expected result / exceptions |
|---|---|---|
| Discover work | Home search/type/intent → Explore with applied filter → Focus Reader | Independent drafts, Clear, no matching results vs empty market, hidden/expired excluded |
| Review priority | Home Spotlight → Reader for job, Contextual Sheet for interview/invitation, full Recruitment Journey for offer | Manual non-looping deck, stable selected ID, origin retained; eligible items only |
| Save/inspect | Bookmark from job/Reader → My Work saved → Reader | Toggle immediate local state; saved expired history readable; no fake application |
| Preference/report | Long press or Reader More actions → save/share/fewer/hide/report | Explicit hide/report confirmation; undo or restore via Profile; no live report |
| Appointment | Agenda/deck → quick details → full journey if desired → confirm or request time | Validate future local time; existing appointment unchanged while pending; withdraw restores previous state |
| Offer/invitation | Review terms/window → accept/interest or decline → confirm | Local response recorded, item removed from active deck, history updated |
| Recovery | Cold launch → branded arrival → Home/skeleton or failure; pull refresh → cache retained + status/retry | Never expose unready content on cold failure; no artificial delay on refresh |
| Profile completion | Incomplete profile CTA → preferred occupation form → local preference saved | Optional for browsing; field and validation in prototype; backend profile contracts pending |

## Employer and shared flows — planning only
Audit registration/role selection, organization membership and workspace switch; vacancy draft/validation/preview/publication/lifecycle; applicant review and recruitment pipeline; interview scheduling/rescheduling, offer terms and outcomes; company/team invitation/permissions; credit/wallet and trust checks if confirmed in release. Identify cross-workspace effects and authorization at each step. No invented route paths, permission names, API endpoints, status enums or wallet actions.

## UI behavior principles
Distinct compositions appropriate to each destination; common semantic tokens, type hierarchy, icons and controls. Contextual sheets for short related tasks, full readers/journeys for complex review, direct routes for real navigation. Keep focus and scroll restoration, non-destructive back, clear state, accessible explicit alternatives. Refer to [interaction](docs/interaction.md), [motion](docs/motion.md), [interaction contracts](docs/interaction-contracts.md) and [exceptional states](docs/ux-patterns.md).

## December 6 grounding update
Source review confirms real worker and employer shells, job search and detail, adaptive posting, application/invitation and conversation flows, hiring/outcome, profile/trust, company/team and scoped commercial surfaces. The screen map must account for these existing capabilities, but their current visual hierarchy is not mandatory. See [product alignment](docs/integration/product-alignment.md) for key semantics and prototype-to-real gaps. Discuss next screen with the owner; no new screen design or navigation decision was made during source intake.

## W02 Explore direction
Owner agreed Adaptive Discovery + Living Marketplace: default browsable marketplace, fluid open/focused/refined states, direct inherited Home criteria. See [Worker Explore](docs/screens/worker-explore.md). Detailed filtering, sort, feed and visual decisions are still proposals.

W02 follow-up: owner accepted a single adaptive feed with sorting, compact discovery hierarchy, progressive refinement and continuous search/results behavior. No For you / All opportunities tabs in Explore; Home retains proactive recommendations. See worker-explore.md for exact scope and unresolved implementation semantics. Visual composition is next.
