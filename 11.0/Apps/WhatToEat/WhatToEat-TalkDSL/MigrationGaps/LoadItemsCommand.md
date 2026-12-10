# Migration gap — LoadItemsCommand

- **Category:** `Other`
- **Source:** `src/WhatToEat/ViewModels/MyRecipesViewModel.cs:1`
- **Message:** Unsupported await expression: `await ExecuteLoadItemsCommand();`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: LoadItemsCommand"
"Unsupported await expression: `await ExecuteLoadItemsCommand();`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/MyRecipesViewModel.cs:1
MAUI type: LoadItemsCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

