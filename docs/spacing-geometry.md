# Spacing and geometry

Preserve V22, not a fabricated global spacing/radius grid. Values below are source-derived reference targets or marked port approximations. For full geometry, computed CSS and actual SVG in app.html are authoritative; CSS px to Flutter logical units requires rendered validation.

| Area | Standard phone geometry |
|---|---|
| Preview | 390×844 default; 17px horizontal content, 19px top, 106px feed bottom reserved (current Flutter viewport mapping) |
| Header | 30px brand symbol, 44px workspace/notification, 7px greeting gap, 38px location row, 11px headline/search gap, 17px search/feature gap |
| Search | White 15px radius, 44px filter, 11px filter radius, 9px inner gap, source border/padding |
| Spotlight | TL16/TR56/BR16/BL26, top20/side17/bottom15; rear cards inset9/18, bottom7/0 in deck stack; 44px controls |
| Discovery | 2 cols, 5×8px category gaps; 44px min rows; 29px artwork; intent gap6, 44px min controls |
| Organic Fold | TL16/TR38/BR16/BL16, source compartment contour; Flutter painter remains measured approximation |
| Dock | 10px outer side, 12px bottom; 36 radius, 6 padding plus border; 3px gaps; active 2.5 grow, active padding8 per side, inactive2; 48px height |
| Compact sheet | Bottom aligned, 26/42 top corners, width min(430,viewport), max min(88%,740), 20px horizontal, bottom max22/safe area |
| Full Reader/Journey | Full viewport, zero radius, top18/side20/bottom22 standard; wide content max about740 |

See [responsive](responsive.md) for breakpoints, [interaction contracts](interaction-contracts.md) for modal/field geometry. Craft edge #CBD9CE, divider #D4DFD4; layered subtle shadows, no universal radius. V21 fine inset spotlight edge, Organic Fold two-layer shadow, dock 0 3px 9px #052f3110 + 0 10px 24px #052f3114, search 0 1px 2px #052f3105. Preserve reference art, outlines and visible hierarchy. Use content-driven responsive sizing not uniform scale. New screen geometry is a proposal until approved.
