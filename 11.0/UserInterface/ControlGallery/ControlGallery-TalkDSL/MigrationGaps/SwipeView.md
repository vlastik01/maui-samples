# Migration gap — SwipeView

- **Status:** Resolved
- **Category:** `Other`
- **Summary:** MAUI SwipeView — swipe left to reveal DeepRose Delete; animal cards with image/name/location.

## Implemented Smalltalk

```smalltalk
"See Shared/ControlGallery.st — SwipeViewDemoPageApp:
  SwipeView rightItems: Delete; itemRow: animal Card;
  #deleteAnimal removes from #items."
^ model
```

## Host / emitter notes

- Live `BuildSwipeView` (HOST_PARITY: SwipeViewReveal).
- Catalog + remigrate: `BundledResolvedGaps/SwipeView.md`, contract `SwipeViewDemo`.
