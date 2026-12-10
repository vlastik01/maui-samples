# Migration gap — FilteredSearchCommand

- **Category:** `Other`
- **Source:** `src/WhatToEat/ViewModels/StartingPageViewModel.cs:1`
- **Message:** Unsupported await expression: `await OnSearch(filter);`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: FilteredSearchCommand"
"Unsupported await expression: `await OnSearch(filter);`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/StartingPageViewModel.cs:1
MAUI type: FilteredSearchCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

