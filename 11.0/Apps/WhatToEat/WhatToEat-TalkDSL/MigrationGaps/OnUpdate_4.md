# Migration gap — OnUpdate

- **Category:** `Other`
- **Source:** `src/WhatToEat/ViewModels/EditRecipeViewModel.cs:138`
- **Message:** Local declaration uses unsupported C# expression: `Item NewRecipe = new Item()             {                 Id = _id,                 RecipeName = ...`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: OnUpdate"
"Local declaration uses unsupported C# expression: `Item NewRecipe = new Item()             {                 Id = _id,                 RecipeName = ...`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/EditRecipeViewModel.cs:138
MAUI type: OnUpdate on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

