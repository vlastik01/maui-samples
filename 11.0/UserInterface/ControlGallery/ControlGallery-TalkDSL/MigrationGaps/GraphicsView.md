# Migration gap — GraphicsView

- **Status:** Resolved
- **Category:** `Shapes`
- **Summary:** MAUI GraphicsView + GraphicsDrawable analog clock → `GraphicsView drawable: #clock` (live DateTime).

## Implemented Smalltalk

```smalltalk
GraphicsView new
  width: 300;
  height: 300;
  drawable: #clock;
  alignment: #center;
  yourself.
```

## Host / emitter notes

Live `AnalogClockControl` invalidates every 100ms. See BundledResolvedGaps/GraphicsView.md and HOST_PARITY: GraphicsViewAnalogClock.
