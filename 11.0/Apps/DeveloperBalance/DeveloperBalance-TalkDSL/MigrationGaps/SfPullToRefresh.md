# Migration gap — SfPullToRefresh

- **Status:** Resolved — dashboard Refresh reloads the in-memory projects and shows the toast Refreshed.

- **Category:** `Other`
- **Source:** `Pages/MainPage.xaml:36`
- **Message:** MAUI control <SfPullToRefresh> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
- **Summary:** Replace with a custom View subclass or compose using built-in TalkDSL widgets.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: SfPullToRefresh"
"MAUI control <SfPullToRefresh> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

## Host / emitter notes

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: Pages/MainPage.xaml:36
MAUI type: SfPullToRefresh on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

