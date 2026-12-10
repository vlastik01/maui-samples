# Migration gap — QuitCommand

- **Status:** Resolved. Live records the quit and keeps the window open. MAUI `Application.Current.Quit()` stays a desktop shell command.
- **Category:** `Other`
- **Source:** `ViewModels/HomeViewModel.cs:14`
- **Message:** Unsupported C# statement: `Application.Current.Quit();`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: QuitCommand"
"Unsupported C# statement: `Application.Current.Quit();`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: ViewModels/HomeViewModel.cs:14
MAUI type: QuitCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

