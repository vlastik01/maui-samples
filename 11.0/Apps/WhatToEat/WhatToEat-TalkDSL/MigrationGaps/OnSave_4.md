# Migration gap — OnSave

- **Category:** `Other`
- **Source:** `src/WhatToEat/ViewModels/NewRecipeViewModel.cs:86`
- **Message:** Local declaration uses unsupported C# expression: `Item NewRecipe = new Item()             {                 Id = Guid.NewGuid().ToString(),        ...`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: OnSave"
"Local declaration uses unsupported C# expression: `Item NewRecipe = new Item()             {                 Id = Guid.NewGuid().ToString(),        ...`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/NewRecipeViewModel.cs:86
MAUI type: OnSave on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

