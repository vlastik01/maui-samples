# Migration gap — DropGestureRecognizer

- **Category:** `Behavior`
- **Source:** `Pages/HomePage.xaml:185`
- **Message:** Gesture 'DropGestureRecognizer' on <OrderCartView> was hoisted to stub #gesture_DropGestureRecognizer.
- **Summary:** Map swipe/pan gestures to explicit MVU messages if needed.

## Suggested Smalltalk

```smalltalk
"Stub for MAUI Behavior DropGestureRecognizer on <OrderCartView>."
"In view:dispatch: wire the control event, e.g.:"
"  onTap: [ dispatch value: #gesture_DropGestureRecognizer ];"
#gesture_DropGestureRecognizer -> [
    model at: #status putImmutable: 'TODO: implement DropGestureRecognizer'.
].
```

## Host / emitter notes

Wire a widget event on <OrderCartView> (onTap:/onChange:/onSubmit:) that dispatches #gesture_DropGestureRecognizer. Ensure LiveDesktop and emitters invoke the block.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Behavior).
Source: /Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/PointOfSale/src/PointOfSale/Pages/HomePage.xaml:185
MAUI type: DropGestureRecognizer on <OrderCartView>
Suggested message: #gesture_DropGestureRecognizer
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

