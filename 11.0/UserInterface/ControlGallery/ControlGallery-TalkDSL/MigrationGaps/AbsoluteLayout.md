# Migration gap — AbsoluteLayout

- **Category:** `Layouts`
- **Source:** `Views/XAML/AbsoluteLayoutDemoPage.xaml`
- **Status:** Resolved — `AbsoluteLayout` widget + `#absTick` proportional bounce (MAUI Timer).
- **Summary:** Labels move with `layoutBounds:` / `layoutFlags: #positionProportional`; gallery `subscriptions:` runs while on this page.

## Implemented Smalltalk

See `Shared/ControlGallery.st` `AbsoluteLayoutDemoPageApp` and `ControlGalleryApp>>subscriptions:`. Bundled catalog: `BundledResolvedGaps/AbsoluteLayout.md`.
