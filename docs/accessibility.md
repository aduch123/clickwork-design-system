# Accessibility — approved refinement, verification incomplete

- Approved V17 responsive layout is the baseline. Preview-only controls live outside the simulated app. Default 390 × 844; compact, large, expanded, tablet, large tablet and current-window presets; portrait/landscape; proportional fit to browser stage. One iframe preserves the running session across resizing.
- Retain 100% Digital Craft type sizes; pixel font declarations converted to relative rem units where applicable. Test scales 125/150/200%. Enlarged text allows wrapping, simplified discovery columns and compact nav, with reduced spotlight decoration for contrast.
- Keyboard focus indicators, skip link, heading-based dialog names and focus, decorative SVG hiding, accessible loading status, targeted 44px minimum controls. Existing reduced-motion policy retained.
- Provisional accessibility refinement, not a compliance certification; real screen readers, system text scaling, comprehensive contrast/target audit, native keyboards and physical devices remain outstanding.
- Wrapper source is generated from app.html; preserve both together.

V22 adds focus and accessible heading restoration after recruitment actions. No compliance certification. Verify with real screen readers, native settings, contrast and physical devices. Flutter now supports preview text scales 100/125/150/200%, reduced-motion controls, heading focus, active dock fallback, Escape dismissal and keyboard dock recovery tests. Real system settings, native screen reader, physical keyboard/touch and full compliance remain unverified.
