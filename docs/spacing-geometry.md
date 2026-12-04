# Spacing and geometry

Preserve V22 rather than invent a universal radius or spacing grid. Reference standard mobile Spotlight: top-left 16, top-right 56, bottom-right 16, bottom-left 26; padding top 20, horizontal 17, bottom 15. The exact responsive overrides remain in reference app.html. V21 adds a fine inset edge and restrained layered shadows; no corner radii changed.

The PoC Organic Fold uses 16/38/16/16 logical-pixel corners and a 31 logical-pixel compartment curve. These are **port approximations**, not newly approved canonical geometry. Measure against V22 before finalizing the component tokens. Apply the responsive and text-scale rules rather than scaling every dimension uniformly. See responsive.md and typography.md.
