# Migration gap — AppShell

- **Category:** `Other`
- **Source:** `AppShell.xaml`
- **Message:** AppShell defines 4 ShellContent routes; multi-page Shell navigation is not automatically wired in MVP.
- **Status:** Resolved (hand-tuned `ShellFlyoutSampleApp` Flyout + `#route` One..Four; catalog `AppShell.md`).

## Implemented Smalltalk

Root MVU uses declarative `Flyout` with `#isFlyoutOpen`, `#route`, per-item `#countOne`..`#countFour`, flyout header, Material Icons item rows, and MainPage detail (hero + hierarchy + counter). `#selectMenuItem` / `#toggleFlyout` / `#closeFlyout` / `#counterClicked`.

See bundled `BundledResolvedGaps/AppShell.md` and `Shared/ShellFlyoutSample.st`.

## Host / emitter notes

Live Flyout stays Overlay + light-dismiss. Material Icons Round glyphs (`LooksOne`..`Looks4`, `Menu`, `Tab`, `WebAsset`) resolve in `TalkDSLMvuEmitter.ResolveMaterialIconLiteral`.
