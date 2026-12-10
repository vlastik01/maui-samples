# Migration gap — NotImplemented

- **Category:** `Other`
- **Source:** `Pages/SettingsViewModel.cs:18`
- **Message:** Unsupported await expression: `await App.Current.Windows[0].Page.DisplayAlertAsync("Not Implemented", "Wouldn't it be nice tho?"...`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: NotImplemented"
"Unsupported await expression: `await App.Current.Windows[0].Page.DisplayAlertAsync("Not Implemented", "Wouldn't it be nice tho?"...`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: Pages/SettingsViewModel.cs:18
MAUI type: NotImplemented on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

