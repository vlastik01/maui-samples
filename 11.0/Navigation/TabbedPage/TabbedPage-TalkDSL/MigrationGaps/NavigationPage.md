# Migration gap — NavigationPage

- **Category:** `Other`
- **Source:** `AppTabbedPage.xaml`
- **Message:** AppTabbedPage has four NavigationPage children, each hosting MainPage; NavigationPage is not a built-in TalkDSL widget in MVP.
- **Status:** Resolved (hand-tuned `AppTabbedPageApp` bottom tabs + per-tab MainPage hierarchy).

## Implemented Smalltalk

Root MVU uses `#tab` (One..Four), per-tab `#countOne`..`#countFour`, docked bottom tab bar (`tab_*.png` + tint), and MainPage detail (eyebrow, selected-tab card, TabbedPage → NavigationPage → MainPage hierarchy, counter). `#selectTab` / `#counterClicked`. Android `ToolbarPlacement="Bottom"` is matched by docking the bar at the bottom on Live.

See `Shared/TabbedPage.st`.

## Host / emitter notes

Bottom tabs are a docked `HorizontalStack` (no TabBar widget yet). Material Icons Round glyphs (`LooksOne`..`LooksFour`, `Tab`, `Layers`, `Article`) resolve in `TalkDSLMvuEmitter.ResolveMaterialIconLiteral`.
