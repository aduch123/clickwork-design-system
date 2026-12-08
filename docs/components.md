# Component contracts — Worker Home V22

Updated December 5, 2026. All listed families have Flutter implementations; shared UI versus playground orchestration is explicit. Status is implemented/review candidate, not pixel-perfect or production-integrated. See [catalog](../COMPONENTS.md) for source mapping. Numeric specs are reference logical targets; CSS in frozen app.html is authoritative.

| Family | Anatomy and reference contract | Host ownership / states |
|---|---|---|
| HomeHeader | Brand symbol 30px standard (25 compact,36 wide), wordmark 23px; workspace outlined pill, 44px notification with unread dot; greeting/location row; editorial headline; search | Location, unread, workspace, callbacks, search draft; splash handoff keys; locale and viewport |
| ReferenceSearch | 15px radius, white, craft edge, search icon20, input14 standard, 44px filter in soft 11px-radius tile | Controller/query submit/filter; focus jade halo; keyboard/recovery |
| SculpturalSpotlight | Corners TL16/TR56/BR16/BL26; 17h/20top/15bottom padding; petrol elliptical gradient at 92%/15% with 60% stop; original ribbons 47%×75%; kicker, title, meta, pay/action, separator, 44px mint arrow | SpotlightItem + open/save; invitation/offer/interview/job; long title/unknown pay, no invented employer |
| Priority deck | Manual stable-ID stack, two rear layers offsets9/18, controls44, count/dots (hide dots above7) | Eligibility/ranking/selection host, no auto loop; zero/one/many, disabled ends, gesture resistance and cancellation |
| Open Glyphs / intent | Custom 29px artwork standard, two-column category rows min44, 5×8 gaps; discovery label13/arrow15; 2×2 intent buttons min44, 6px gap, transparent outline | Filter callback/direct Explore, large text one column; no inline duplicate Home feed |
| Agenda | Above feed; compact update rows, unread status, date-first full appointment in My Work; cap busy Home at3 plus full queue | Entries and callbacks, no invented events; empty new worker next-step guidance; confirmed/pending/history |
| Organic Fold | Identity/name/type/bookmark; title/location; sculptural lower compensation/schedule/relevance and arrow; 16/38/16/16 corners; authentic identity slot, 23px pay | Opportunity and callbacks; regular/daily/project/recurring; save, long press, unknown salary, expired saved, long title, privacy |
| Focus Reader | Full ivory reader, petrol hero asymmetrical 16/38/16/16, original identity/title/metadata/pay/timing, About/Timing and More actions | Host active job, focus/origin, expired warning; no invented Apply action |
| Contextual Sheet / Recruitment Journey | See interaction-contracts.md; compact versus full-height; heading, facts/status, actions, form/confirmation, timeline as appropriate | Host mock state; real permissions/terms/data production-owned; no duplicate generic heading |
| Floating Pill | White shell radius36, border/craft shadows, padding6+edge, 3 gap, 48px controls, active grow2.5 and 16px horizontal padding versus4 inactive, active radius28 | Selected tab/onSelect/focus; adaptive all labels tablet, icon+active label phone; keep independent page state |
| Connection Splash | Exact symbol/layers, sculptural backdrop, organic stage, wordmark/status; 3200ms including handoff | OnComplete, actual header targets, reduced motion/handoff; lifecycle/data coordination host |
| Loading/recovery | Structural skeletons preserving real content geometry, progressive reveal, retry/error and cache-preserving refresh | Ready/cold/slow/failure/refresh simulation host; native actual request state later |

## Common contract
Presentation-only shared widgets take typed data/callbacks, semantics, locale, text scaling and viewport inputs. Hosts own session, routes, authority, persistence and request lifecycle. Mock fixtures only in playground. Some composed surfaces currently host-local (Reader, modal orchestration, deck/priority), extract at integration boundary instead of copying fake state. Actual APIs and final reusable interface for future screens are not yet fixed. Use existing components where they fit; new variants require explicit design spec, state matrix and review.
