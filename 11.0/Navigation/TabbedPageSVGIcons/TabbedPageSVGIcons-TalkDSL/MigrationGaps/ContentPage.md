# Migration gap — ContentPage

- **Category:** `Other`
- **Source:** `MainPage.xaml`
- **Message:** MyTabbedPage hosts three ContentPage children with SVG→PNG tab icons; ContentPage is not a built-in TalkDSL widget in MVP.
- **Status:** Resolved (hand-tuned `TabbedPageSVGIconsApp` bottom tabs + per-tab SVG preview pages).

## Implemented Smalltalk

Root MVU uses `#tab` (`Tab 1` / `Tab 2` / `Tab 3`). Docked bottom tab bar with tinted `apple.png` / `android.png` / `windows.png`. Each page shows eyebrow, title, lead, large icon preview on `#ECE7FF` canvas, source-path + `IconImageSource` code labels, and the tint hint callout. `#selectTab`. Android `ToolbarPlacement="Bottom"` matched by docking the bar at the bottom.

See `Shared/TabbedPageSVGIcons.st`.

## Host / emitter notes

Bottom tabs are a docked `HorizontalStack` (no TabBar widget yet). Migrator already rasterized SVGs to PNG in `Assets/` via `MauiSvgRaster`.
