# Worker Home Flutter migration — integrated implementation

The V22 reference remains immutable. This batch adds the full Home composition, reusable header, discovery glyphs, Agenda and floating dock; in-device Reader and contextual panels; Direct Explore, saved jobs, local recruitment responses, hide/restore and preference actions; pinned feed controls, refresh, phone/tablet presets and a subset of data scenarios. All state is simulated in the playground. Supporting destinations are not final designs.

This is an implementation checkpoint, not parity approval. Remaining: exact visual comparison, complete priority scoring/expiry and stable-ID model, directional navigation/anchored morph fidelity, complete recruitment journey, full localization, progressive skeleton/loading and offline-first-launch, busy/expired fixtures, employer identity photo assets, precise responsive and text scale/accessibility verification, Flutter integration tests. Preview-only controls are outside the device surface.

The previous font CI run 47405947151 downloaded fonts successfully but failed static analysis on two informational warnings. Both warnings are addressed here. The new code requires CI verification. No production changes.
