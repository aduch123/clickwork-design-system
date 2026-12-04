# UX patterns — approved V20 resilience direction

- Maintain original V19 standard state, logo, splash, Organic Fold, priority deck and all approved interactions.
- Unknown salary is a labeled unknown, never zero; do not attach a currency/unit when no amount is provided.
- Employer identity distinguishes missing logo from intentionally private identity; use initials or lock respectively.
- Long titles: limit spotlight preview to 3 lines (4 with increased text), allow full title in Reader and wrap feed title; implement as content-driven rules in production.
- Separate zero recommendations from zero marketplace inventory. Latest and Explore remain accessible in the first case.
- Expired vacancies are excluded from active discovery and spotlight but retain saved historical details. Expired offers leave active priority deck.
- New workers receive next-step guidance, not invented recruitment activity. Incomplete profiles are never blocked from browsing.
- High activity volume: cap Home at 3 rows, link to full queue. Large decks use numeric position instead of many dots (more than 7).
- Cached refresh failure must preserve content. Cold-start failure offers retry; external scenario control enables connection recovery in the demo.
- Device and scenario controls are test harness features, not production UI. Scenario switching resets mock session only, not device or localization settings.

Use content-driven exceptional states rather than scenario-specific production code. Never perform consequential actions without explicit confirmation. No real data or requests in the playground.
