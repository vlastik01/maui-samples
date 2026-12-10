# Migration gap — CurrentWidget

- **Status:** Resolved. The phone-only second `CurrentWidget` uses the same `currentWidget` method. The desktop Live layout shows it once, beside the wind compass.
- **Category:** `Other`
- **Source:** `Pages/HomePage.xaml:59`
- **Message:** MAUI control <CurrentWidget> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
- **Summary:** Replace with a custom View subclass or compose using built-in TalkDSL widgets.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: CurrentWidget"
"MAUI control <CurrentWidget> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

## Host / emitter notes

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: Pages/HomePage.xaml:59
MAUI type: CurrentWidget on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

