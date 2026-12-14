# Migration gap — AppShell

- **Category:** `Other`
- **Source:** `AppShell.xaml`
- **Message:** AppShell mixes FlyoutItems with a multi-Tab FlyoutItem; multi-page Shell navigation is not automatically wired in MVP.
- **Status:** Resolved (hand-tuned `ShellMixedSampleApp` Flyout + tabs; catalog `AppShell.md`).

## Implemented Smalltalk

Root MVU uses declarative `Flyout` with `#isFlyoutOpen`, `#flyout` (Flyout One..Four), `#tab` (implicit title or Tab 1..4), per-instance counters, flyout header, Material Icons item rows, Shell hamburger chrome, bottom tab bar only for Flyout Two, and MainPage detail (context hero + hierarchy + counter). Messages: `#selectFlyoutItem` / `#selectTab` / `#toggleFlyout` / `#closeFlyout` / `#counterClicked`.

See bundled `BundledResolvedGaps/AppShell.md` and `Shared/ShellMixedSample.st`.

## Host / emitter notes

Live Flyout stays Overlay + light-dismiss. Bottom tabs are a docked `HorizontalStack` (no TabBar widget yet) with tinted `tab_*.png` icons. Material Icons Round glyphs resolve in `TalkDSLMvuEmitter.ResolveMaterialIconLiteral`.
