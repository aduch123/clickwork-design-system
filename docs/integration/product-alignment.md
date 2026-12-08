# Existing product and approved design — alignment notes

December 6, 2026: first source-grounded audit of both owner-supplied application snapshots. This is a nonconfidential design summary; detailed private codebase audit stays with the owner. The existing implementation and prior product specification are evidence, not limits on the redesign. The owner approves consequential product changes. Do not change V22 or production contracts on the basis of this audit alone.

## Grounded understanding
- ClickWork is an employment/recruitment marketplace spanning worker, individual-employer and company workspaces, with one personal account and scoped hiring identities. Identity, role permissions and ownership matter when switching workspaces. Existing mobile shell has five worker and four employer destinations, with notifications accessed separately. Posting is an action rather than a peer tab. Names in existing UI and approved prototype differ; preserve approved design while mapping real destinations deliberately.
- Existing product uses an adaptive job-posting model with work category, timing, schedule, duration, workplace, pay and requirements as separate dimensions. Recurring is a schedule attribute rather than an exclusive job type. The four approved Home discovery glyphs can be derived shortcuts. Do not force every job into one mutually exclusive presentation category. Preserve compensation basis, public location privacy and remote eligibility.
- Real discovery supports search, area selection, location-based discovery, filters, ranked/browse feeds and pagination. Use actual capabilities in planning future screens, and propose improvements where appropriate. All areas does not mean remote; exact location is not generally public. Incomplete profile must not prevent browsing.
- Recruitment is more than an application list: application and invitation source history, job-linked conversations, candidate progression, offers, hire recording/correction and later outcomes must be kept distinct. Replying to an invitation is not applying. Current code contains unified and legacy hiring paths; do not assume they have identical state machines. Messaging is an actual feature, not merely a speculative placeholder.
- Recorded hire is not proof of completed work. Outcome reports, work evidence, reviews, reputation and points require their own verified contracts. Trust claims are specific named checks, not a generic paid verification badge. Employer/company authority and privacy must remain separate.
- Commercial credits concern users paying the platform, not employer-to-worker payments. Wallets are scoped to the acting identity. Costs/activation are authoritative and must not be fabricated; free and safety actions must not be falsely paywalled. Payroll, escrow and detailed work supervision remain outside existing release scope.
- Actual mobile already has localization infrastructure for English and Amharic. Native language, device and backend localization acceptance remain separate gates. Source presence and historical test reports do not prove live production readiness.

## Design-to-implementation questions (not new approvals)
| Approved direction | Real-product alignment |
|---|---|
| Open Glyphs, intent filters, Direct Explore | Map shortcut semantics to adaptive job dimensions; define overlapping filters, geography and privacy rules before implementation. |
| Sculptural mixed priority deck / Agenda | Use real authorized item states and dates. Structured interview scheduling, confirmation and rescheduling need further contract investigation; an interview-related status is not a booked appointment. Do not fabricate or silently remove the approved prototype behavior. |
| Focus Reader | Preserve its approved presentation; actual application/short-work actions, requirements, eligibility and disclosure belong in the real job/application journey design. |
| Saved and recommendations | Existing saved-job capability confirmed; exact preference, hide and spotlight policies require mapping or proposed new contracts. |
| Worker / employer navigation | Reconcile existing product destination semantics and approved design labels; retain actual scoped access and state restoration. |
| Recruitment / profile / trust / credits | Design full real journeys and recovery states, rather than assuming the Home preview covers these domains. |

## Continuing
Do not reopen the approved Home creative identity or start production integration from these notes alone. Discuss next design group with the owner after source discovery. Read the actual source for each feature-specific contract. The design workstream can proceed independently of Codex's prepared W01 prototype handoff. Update the product, UX and screen specifications with approved changes; never assume an audit finding itself approves a new design or backend behavior.
