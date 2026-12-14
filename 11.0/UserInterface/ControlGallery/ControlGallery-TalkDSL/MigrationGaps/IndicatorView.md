# Migration gap — IndicatorView

- **Status:** Resolved
- **Category:** `Other`
- **Summary:** IndicatorView Position dots synced with CarouselView via `#indicatorIndex` + `Cmd swipe:to:`.

## Implemented Smalltalk

```smalltalk
"Resolved: Position ↔ dots (MaximumVisible 12, proportional)"
"See Shared/ControlGallery.st — IndicatorViewDemoPageApp:
  ScrollView animationKey: #indicatorCarousel
    carouselPosition:/carouselDotCount:/onCarouselPosition:;
  indicatorDots: onTap → #swipeToIndicator → Cmd swipe: #indicatorCarousel to: idx;
  onCarouselPosition: → #selectIndicator updates #indicatorIndex."
^ model
```

## Host / emitter notes

- Dots: 12×12 Cards (`#512BD4` / `#C4B5FD`), MaximumVisible 12.
- Finger swipe → `onCarouselPosition:` → `#selectIndicator` → active dot.
- Dot tap → `#swipeToIndicator` → `Cmd swipe:to:` → host scrubs Offset like a swipe → same report path.
- Catalog: `BundledResolvedGaps/IndicatorView.md`; remigrate: `IndicatorCarouselDemo`.
