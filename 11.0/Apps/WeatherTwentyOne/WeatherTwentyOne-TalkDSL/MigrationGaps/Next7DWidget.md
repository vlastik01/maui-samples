# Migration gap — Next7DWidget

- **Status:** Resolved. `#week` plus `dayCard:` draws the seven-day row and the blue temperature span.
- **Category:** `Other`
- **Source:** `Pages/HomePage.xaml:65`
- **Message:** MAUI control <Next7DWidget> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
- **Summary:** Replace with a custom View subclass or compose using built-in TalkDSL widgets.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: Next7DWidget"
"MAUI control <Next7DWidget> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

## Host / emitter notes

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: Pages/HomePage.xaml:65
MAUI type: Next7DWidget on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

