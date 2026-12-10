# Migration gap — OnSave

- **Category:** `Other`
- **Source:** `src/WhatToEat/ViewModels/NewRecipeViewModel.cs:82`
- **Message:** Local declaration uses unsupported C# expression: `string[] ingredientStringList = (Ingredients ?? string.Empty).Split(new string[] { "\n" }, String...`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: OnSave"
"Local declaration uses unsupported C# expression: `string[] ingredientStringList = (Ingredients ?? string.Empty).Split(new string[] { "\n" }, String...`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/NewRecipeViewModel.cs:82
MAUI type: OnSave on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

