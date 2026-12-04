# Responsive design — approved V17/V18

- Below 360 CSS px: compact spacing, wrapping welcome row and smaller mark; standard 360–430 px retains V16 geometry.
- 431–719 px: fluid single-column content capped at 600 px, with larger discovery controls.
- 720 px and above: two-zone Home (Spotlight left, Discovery right), Agenda spanning both zones above recommendations; two-column feed. At 1050 px and above, three-column feed. Content capped at 1240 px, application at 1440 px.
- Landscape at 960 px and above: headline and search share a row; three-column activity strip. Short landscape views compact the dock, retain scrolling and reduce splash stage dimensions.
- Tablet navigation keeps the same floating pill, displaying all destination labels. Contextual sheets are bounded to 560 px; full-screen Reader/Journey have an approximately 740 px readable content column.
- Splash choreography, duration and logo are unchanged; only the abstract background SVG is adapted to fill the wider canvas.
- Safe-area support and VisualViewport-based keyboard accommodation are added; actual device insets and keyboard behavior are not yet verified. No physical touch testing, font availability verification or accessibility/large-text sign-off.
- Supporting destinations remain previews. No production files changed. Breakpoints are proposals pending user approval.

Device preview defaults to 390 × 844; support 320 × 568, 430 × 932, 540 × 960, 768 × 1024, 800 × 1280, current window and both orientations. Preserve session state across changes. Preview-only controls stay outside the simulated application. Use safe areas and native keyboard testing before production. Historical “proposed” language above was superseded by user approval of V17/V18.
