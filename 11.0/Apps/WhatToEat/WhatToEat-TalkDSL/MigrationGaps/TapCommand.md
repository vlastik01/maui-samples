# Migration gap — TapCommand

- **Category:** `Other`
- **Source:** `src/WhatToEat/ViewModels/SearchResultDetailViewModel.cs:1`
- **Message:** Unsupported await expression: `await Launcher.OpenAsync(url);`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: TapCommand"
"Unsupported await expression: `await Launcher.OpenAsync(url);`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/SearchResultDetailViewModel.cs:1
MAUI type: TapCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

