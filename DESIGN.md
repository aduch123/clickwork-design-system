# Design system — approved foundation and specification index

## Identity
Modern Organic: bold editorial typography, sculptural asymmetric shapes, calm spacious functional surfaces, petrol/jade depth, restrained mint/amber. Digital Craft typography: Space Grotesk display and DM Sans functional text; Noto Sans Ethiopic for Amharic. Brand mark is the exact V15 interlocking people symbol; final splash uses the same pixels and live wordmark. No fabricated employer logos or decorative job imagery. Consistency in system, diversity in composition; do not repeat a large spotlight on every screen.

| Token | Value | Role |
|---|---|---|
| Petrol | #052F31 | Primary deep surfaces/actions |
| Jade | #105653 | Interactive accents/secondary depth |
| Mint | #A6E8C8 | Contrast/action on petrol, offer accents |
| Ivory | #F5F3EC | App background |
| Amber | #EFB84D | Restrained graphic/unread accent |
| Ink | #142B2A | Main text |
| White | #FFFEFA | Cards/sheets/surfaces |
| Soft | #E7EFE6 | Secondary fills |
| Craft text | #49665C | Supporting text |
| Craft control | #41655D | Muted utility icons |
| Craft edge/divider | #CBD9CE / #D4DFD4 | Outlines/separators |

Base muted #536C65, line #D8DDD3 and gold #F3E8D1 remain historical primitives; use semantic token mappings in [colors.json](tokens/colors.json). No unapproved global dark mode or new status palette. Contrast must be checked rather than assumed. Exact field/button/status colors are component-specific V22 rules.

## Typography at 100% standard phone
| Role | Family | Logical target | Weight | Leading | Tracking |
|---|---|---:|---:|---:|---:|
| Home headline | Space Grotesk | 29 | 700 | 1.07 | -.035em |
| Section | Space Grotesk | 21 | 650 | 1.20 | -.025em |
| Spotlight title | Space Grotesk | 29 | 650 | 1.12 | -.035em |
| Job title | DM Sans | 19 | 650 | 1.20 | -.025em |
| Spotlight pay | Space Grotesk | 25 | 700 | 1.18 | -.02em |
| Organic Fold pay | Space Grotesk | 23 | 700 | 1.15 | -.025em |

Compact/expanded/tablet overrides in [typography](docs/typography.md) and [tokens](tokens/typography.json); actual Flutter metrics checked against exact HTML with pinned identical font bytes. Keep variable weight axes and tabular/lining figures for pay. Body/control sizes follow source; don't apply a new global style indiscriminately.

## Detailed specifications
- [Brand and assets](docs/brand-identity.md), [typography](docs/typography.md), [spacing/geometry](docs/spacing-geometry.md), [iconography](docs/iconography.md).
- [Component catalog](COMPONENTS.md), [component contracts](docs/components.md), [forms/feedback](docs/interaction-contracts.md).
- [Interaction](docs/interaction.md), [motion](docs/motion.md), [responsive](docs/responsive.md), [accessibility](docs/accessibility.md), [localization](docs/localization.md), [exceptional states](docs/ux-patterns.md).
- Exact source for approved Home details: references/worker-home-v22/app.html and index.html. CSS selectors, SVG paths and JS interactions take precedence over rounded summaries and implementation approximations. Do not universalize Home-only tokens unless approved.
- Original design register archives the experiments and evolution through V22. Current approved decisions in [DECISIONS.md](DECISIONS.md). Other screens do not yet have approved visual specifications.
