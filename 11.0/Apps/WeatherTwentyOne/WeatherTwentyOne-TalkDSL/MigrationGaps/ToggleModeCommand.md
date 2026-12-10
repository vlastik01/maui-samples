# Migration gap — ToggleModeCommand

- **Status:** Resolved. `#toggleMode` flips `#isDarkTheme` and the home page sets `userAppTheme:`.
- **Category:** `Other`
- **Source:** `ViewModels/HomeViewModel.cs:46`
- **Message:** Unsupported C# statement: `App.Current.UserAppTheme = App.Current.UserAppTheme == AppTheme.Light ? AppTheme.Dark : AppTheme....`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: ToggleModeCommand"
"Unsupported C# statement: `App.Current.UserAppTheme = App.Current.UserAppTheme == AppTheme.Light ? AppTheme.Dark : AppTheme....`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: ViewModels/HomeViewModel.cs:46
MAUI type: ToggleModeCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

