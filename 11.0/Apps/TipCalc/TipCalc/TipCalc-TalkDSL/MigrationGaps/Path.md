# Migration gap — Path

- **Category:** `Other`
- **Source:** MAUI `Path` (SVG geometry beside AvatarView fallbacks)
- **Message:** No first-class Path widget in MVP; was a placeholder Label.
- **Status:** Resolved (bundled TalkDSL catalog). Sibling `Path_*` share subject.

## Implemented Smalltalk

TipCalc torn edge is a filled `Path` under the paper check. See `TipCalcPageApp >> view:`.

## Host / emitter notes

- Fill is paper `#FFFDF6` / `#2E2B26`. Height 10, no stroke, stretched to the check width.