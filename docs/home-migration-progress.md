# Worker Home Flutter migration — integrated implementation

The V22 reference remains immutable. This batch adds the full Home composition, reusable header, discovery glyphs, Agenda and floating dock; in-device Reader and contextual panels; Direct Explore, saved jobs, local recruitment responses, hide/restore and preference actions; pinned feed controls, refresh, phone/tablet presets and a subset of data scenarios. All state is simulated in the playground. Supporting destinations are not final designs.

This is an implementation checkpoint, not parity approval. Remaining: exact visual comparison, complete priority scoring/expiry and stable-ID model, directional navigation/anchored morph fidelity, complete recruitment journey, full localization, progressive skeleton/loading and offline-first-launch, busy/expired fixtures, employer identity photo assets, precise responsive and text scale/accessibility verification, Flutter integration tests. Preview-only controls are outside the device surface.

The previous font CI run 47405947151 downloaded fonts successfully but failed static analysis on two informational warnings. Both warnings are addressed here. The new code requires CI verification. No production changes.

## V22 fidelity correction

Compared user screenshot against the preserved 390×844 home and activity references and the actual V22 CSS/SVG. Ported outline icon paths and discovery artwork, reference surface colors and shadow values, header control geometry, proportional slice scaling for spotlight ribbons, card folds and stack spacing. Restored spotlight job bookmark and Project Assistant Reader. Fonts remain the approved Digital Craft rather than the reference capture's fallback. This is source-level correction; rendered parity has not yet been established. Initial integrated Home CI run 47407014338 passed before this batch.

## Delivery-oriented prototype checkpoint

The user approved batching meaningful remaining prototype work and keeping production integration a separate phase. CI run 47491230886 succeeded at d40374a. This batch addresses missing profile preference interaction on Home, local preference persistence for the preview session, translated discovery search, explicit expired saved-job label and Reader notice, and the reference endnote. Added an expired-card behavior test and a handoff checklist. New commit requires verification. Existing small visual differences and exact splash frames are documented follow-up items, not reasons to repeat a per-pixel iteration indefinitely. No production source changed.

## Current status pointer

The earlier checkpoint descriptions are historical. [PROGRESS.md](../PROGRESS.md) is the only current overall status/next-task summary; the [parity register](v22-parity-register.md) records technical batches and open verification. Do not treat initial PoC gaps as current implementation absences.
