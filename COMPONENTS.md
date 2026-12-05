# Reusable Flutter component index

Read [docs/components.md](docs/components.md) for anatomy, state and host contracts; [DESIGN.md](DESIGN.md) for foundations; [motion](docs/motion.md) for choreography. Public exports live in packages/clickwork_ui/lib/clickwork_ui.dart. Do not reproduce components in each destination when suitable shared widgets exist.

| Family | Implementation | Status |
|---|---|---|
| Theme, typography, color | foundations.dart; generated_colors.dart; generated_typography.dart | Shared, used; rendered fidelity under review |
| Logo/header/search | HomeHeader, ReferenceSearch in home_sections.dart | Shared, implemented |
| Organic Fold + identity | OrganicFold, EmployerIdentity in components.dart | Shared, implemented |
| Sculptural Spotlight | SculpturalSpotlight, RibbonArt in components.dart | Shared, implemented |
| Mixed priority deck | ReferenceDeckSwipe, host deckWidget/priority.dart | Interaction shared, orchestration mock host |
| Open Glyphs/intent | OpenDiscovery, DiscoveryGlyph in home_sections.dart | Shared, implemented |
| Agenda | Agenda, AgendaRow, AgendaAppointment in home_sections.dart | Shared, implemented |
| Floating Pill | FloatingPill in home_sections.dart | Shared, implemented |
| Connection | ConnectionSplash in splash.dart | Shared, implemented; exact phase verification pending |
| Loading | reference_loading.dart | Shared skeleton/banner/recovery; simulation host-owned |
| Reader, contextual sheet, recruitment journey | apps/playground/lib/main.dart | Implemented in host; extract presentation for production reuse when integrating |
| Motion, locale, icons, viewport | reference_motion.dart, reference_locale.dart, reference_icons.dart, reference_viewport.dart | Shared, implemented; native review pending |

Paths are relative to packages/clickwork_ui/lib/src unless host path specified. The playground is not a production dependency. Before designing new controls/forms, check whether the approved component fits the task; if not, document a new proposed contract and review it. No universal unapproved component library. Do not edit generated Dart tokens manually.
