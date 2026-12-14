# Migration gap — Brushes demos shell

- **Category:** `Other`
- **Source:** `Views/MainPage.xaml` + demo pages
- **Message:** Migrator left an empty home BindableLayout and an unwired PassingData-style shell; AllSolid items and Update timer were empty.
- **Status:** Resolved (hand-tuned `BrushesDemosApp`).

## Implemented Smalltalk

`#route` menu / solid / allSolid / linear / radial / css / update. Hero card + six demo rows. Solid / linear / radial / CSS swatches via `backgroundColor` / `backgroundBrushStart:` / `backgroundBrushEnd:` / `fillKind: #radial`. All solid colors: curated Brush.* name+hex list. Update page: `Cmd delay: 1000` `#tickBrushes` cycles palette colors. Navigation via `NavStackChrome`.

See `Shared/BrushesDemos.st`.

## Host / emitter notes

Live Card gradients use diagonal LinearGradientBrush (or radial via `fillKind: #radial`); horizontal/vertical EndPoint variants share the same Live brush API.
