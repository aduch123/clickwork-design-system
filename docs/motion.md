# Motion — approved Connection and interaction system

- Original V15 symbol preserved byte-for-byte. Three transparent color-separated raster layers are animation-only; the final mark is the exact V15 asset. Live wordmark remains Space Grotesk.
- Splash composition: full-bleed petrol, sculptural jade geometry, mint and amber lower ribbons, thin contour lines, an ivory organic stage with fine border, a compact top line and a small status caption. Proposed tagline: “Where people and opportunity meet.”
- Cold launch: 0–0.4s awakening; 0.4–1.3s figures approach; 1.3–1.9s mint crossover and wordmark reveal; 1.9–2.5s full identity held; 2.5–3.2s decorative layers dissolve and the actual logo and wordmark move into the measured Home header bounds.
- Reduced motion: static lockup for about 180ms, then structural loading if required. Slow network: data readiness simulated concurrently; unresolved sections keep skeletons after the handoff. Failure: complete brand introduction then show retry screen, with no exposure of unready Home. Refresh unchanged.
- Replay via Profile → Replay splash animation or existing connection simulation. Normal page reload replays the cold launch. `?ready=1` skips the initial splash. Native cold vs warm lifecycle and real loading synchronization remain production tasks.
- The new splash is the only intended visible design change; header, Spotlight, discovery, Agenda, Organic Fold, navigation and approved interactions are not restyled.

V22 is the choreography reference. Flutter PoC has preliminary handoff coordinates and easing, not exact equivalent motion. Record frame/time measurements; normal and reduced-motion paths both need validation.

## Exact timing contract (V22 source-port targets)

| Transition | Duration | Curve / path |
|---|---:|---|
| Navigation content | 300ms | cubic(.22,.8,.25,1), directional ±100% viewport, preserve scroll |
| Anchored dock | 340ms | measured active pill rect and icon centers, same out curve |
| Deck change | 310ms | out curve, ±22px, .96 scale, ±1.5° rotation, opacity .55→1 |
| Deck height | 270ms | out curve; keep selected stable ID |
| Reader entrance | 280ms | out curve, +25% horizontal, .25→1 opacity |
| Compact sheet | 300ms | out curve, from own-height 100% below |
| Backdrop | 220ms | CSS ease cubic(.25,.1,.25,1); reader #052f3190, general #052f3177 |
| Dismiss | 210ms | cubic(.4,0,1,1), reverse spatial path; handle drag >72px |
| Press feedback | 160ms | scale .97, cancel on pointer movement |
| Save pop | 300ms | .82→1.17 at 55%→1; no pop on unsave |
| Feed change | 180ms | opacity .75→1 ease-out |
| Discovery feedback | 320ms | source discovery-hit before direct route |
| Recruitment status | 220ms | opacity 0→1 and translate 5px→0 |
| Toast | 200ms | CSS ease +20px slide, visible1600ms |

Splash exact phase targets (milliseconds from start): arc1350; sweep1650; thread1700+80 delay; disc900+100; orbit1200+200; left/right1050+360/+460; bridge650+1220; final mark at1880; name570+1310; tagline450+1480; footer500+600; three ticks450 each at450/1100/1800. Handoff at2500 for700 cubic(.64,.04,.19,1), intermediate 18% travel at35%, scene fade 14–82%, decor fade200. Source keyframes and path geometry authoritative; implementation ReferenceMotion constants and splash.dart. Respect system reduced motion, keep actions/feedback/semantics while removing nonessential spatial animation. Interruptions/cancellation and native timing remain verification items. Current Flutter motion implementation is much further than initial PoC text above; see PROGRESS.md and parity register. Screenshot timing filter is diagnostic, not an acceptance tolerance.
