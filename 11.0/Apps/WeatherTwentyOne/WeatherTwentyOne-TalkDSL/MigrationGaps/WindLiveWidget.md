# Migration gap — WindLiveWidget

- **Status:** Resolved. `HomePageApp >> windWidget` stacks the compass images and the 14 | 25 reading. The needle uses `rotateCycle:` / `rotateEvery:` so the host turns that image only and does not rebuild the page.
- **Category:** `Other`
- **Source:** `Pages/HomePage.xaml:53`
- **Message:** MAUI control <WindLiveWidget> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
- **Summary:** Replace with a custom View subclass or compose using built-in TalkDSL widgets.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: WindLiveWidget"
"MAUI control <WindLiveWidget> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

## Host / emitter notes

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: Pages/HomePage.xaml:53
MAUI type: WindLiveWidget on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

