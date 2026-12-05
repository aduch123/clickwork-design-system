# Typography — Digital Craft

| Role | Family | Size | Weight | Tracking |
|---|---|---:|---:|---|
| Hero headline | Space Grotesk | 33 | 700 | -0.035em |
| Section heading | Space Grotesk | 21 | 650 | -0.025em |
| Spotlight title | Space Grotesk | 29 | 650 | See source selector |
| Job title | DM Sans | 19 | 650 | See source selector |
| Pay | Space Grotesk | 25 | 700 | -0.02em |

Hero line height 1.07. Supporting text and controls use DM Sans. Fonts fall back to Noto Sans Ethiopic, Inter, Arial and sans-serif. Narrow-viewport typography overrides in the source are part of the specification; do not replace them with a new global font rule. Pinned local font preparation is implemented; paired browser captures verify matching font bytes, not native visual/linguistic acceptance. No font binaries committed.

V21 refinements: at 360–719px discovery 13, intent filters 12, search 14, employer 13, employer metadata 11, listing details/relevance and Agenda metadata 12, spotlight action 12 (CSS px at 100%). Early PoC used fallback fonts; current release build uses prepared pinned fonts. No font binaries committed. Arrange authorized font assets locally and verify native and web rendering before migration sign-off. Flutter weights 650 and exact optical metrics need explicit comparison; do not assume browser equivalence.

## Flutter implementation — first role mapping

The playground prepares Space Grotesk, DM Sans and Noto Sans Ethiopic from official Google Fonts sources pinned to commit `4662aa00aa3cbe69de11428b65ead922c2ab9683`. Run `python3 tools/prepare_fonts.py` before Flutter dependency resolution or compilation. Font and OFL license resources are generated locally and ignored by Git; licenses are included as build assets. No runtime font CDN is required. The package uses namespaced variable families, exact 650 weight axes for relevant roles, Ethiopic fallback and tabular/lining numeric features.

The generic 33px hero and 25px pay values above have component-specific overrides in V22: Home's editorial headline is 29 at standard mobile, 27 below 360, 33 at expanded phone, and 34–46 at tablet widths; Organic Fold compensation is 23 (20 at compact widths). These are reflected in the generated role tokens. Spotlight title and pay use the original 29/25 roles (26/22 compact). Job title is 19 (17 compact). Current quick rendered comparison uses the identical prepared font bytes and Flutter variable roles. Visual differences, native font rendering and language review remain open; see PROGRESS.md.
