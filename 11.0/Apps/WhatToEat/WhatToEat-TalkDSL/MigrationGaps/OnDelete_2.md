# Migration gap — OnDelete

- **Category:** `Other`
- **Source:** `src/WhatToEat/ViewModels/EditRecipeViewModel.cs:126`
- **Message:** Unsupported C# statement: `SemanticScreenReader.Announce(RecipeName + " recipe deleted.");`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: OnDelete"
"Unsupported C# statement: `SemanticScreenReader.Announce(RecipeName + " recipe deleted.");`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/EditRecipeViewModel.cs:126
MAUI type: OnDelete on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

