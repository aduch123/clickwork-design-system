# Flutter migration plan

1. Bootstrap repo with immutable V22, documentation, extracted tokens and approved decision records. (Prepared.)
2. Port the approved PoC into a shared package and web playground without redesign. Verify package asset resolution, token sync, analyzer, tests and release build. (Prepared on feature branch; execution pending.)
3. Confirm actual Digital Craft and Amharic fonts on the target platform, compare the three PoC components with V22 and improve fidelity.
4. Extract app shell, navigation, reader and sheets; migrate stable-ID state and priority logic, then discovery, Agenda, feed, loading and remaining interactions.
5. Add localization, accessibility, data scenarios and preview controls at V22 parity. Implement content-driven edge cases.
6. Rerun native/Flutter Web and visual regression; obtain explicit V22 parity approval before labeling Flutter Home canonical. Only then start Explore design on the shared foundation.
7. Integrate tagged UI package into the production app after backend contract/authorization and native device tests. Hosting is a separate authenticated-preview decision.

Do not merge a partial PoC as if it were the complete Home.

## Delivery sequencing update

Prioritize a usable Worker Home prototype and a single consolidated review. Keep all V22 decisions and reference files unchanged. Run routine build/analyze/tests and quick capture; perform full visual/interaction review as one acceptance batch, fixing delivery-blocking regressions first. Do not claim pixel-perfect parity or approve a canonical tag without user acceptance. Supporting destinations remain navigation demonstrations, not new screen designs. Production integration is a separate task after prototype review; the actual Flutter application and backend contracts must be inspected before integration.
