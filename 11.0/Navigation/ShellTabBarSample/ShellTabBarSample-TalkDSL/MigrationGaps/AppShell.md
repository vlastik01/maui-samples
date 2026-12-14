# Migration gap — AppShell

- **Category:** `Other`
- **Source:** `AppShell.xaml`
- **Message:** AppShell defines a TabBar with four Tabs; multi-page Shell navigation is not automatically wired in MVP.
- **Status:** Resolved (hand-tuned `ShellTabBarSampleApp` TabBar + per-tab MainPage).

## Implemented Smalltalk

Root MVU uses `#tab` (One..Four), per-tab `#countOne`..`#countFour`, docked bottom tab bar (`tab_*.png` + tint), and MainPage detail (eyebrow, selected-tab card, Shell hierarchy, counter). `#selectTab` / `#counterClicked`. `Shell.FlyoutBehavior="Disabled"` — no Flyout.

See `Shared/ShellTabBarSample.st`.

## Host / emitter notes

Bottom tabs are a docked `HorizontalStack` (no TabBar widget yet). Material Icons Round glyphs (`LooksOne`..`LooksFour`, `Tab`, `Folder`, `Layers`, `Article`) resolve in `TalkDSLMvuEmitter.ResolveMaterialIconLiteral`.
