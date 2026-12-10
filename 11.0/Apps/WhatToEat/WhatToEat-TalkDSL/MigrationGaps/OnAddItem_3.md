# Migration gap — OnAddItem

- **Category:** `Other`
- **Source:** `src/WhatToEat/ViewModels/SearchResultDetailViewModel.cs:115`
- **Message:** Local declaration uses unsupported C# expression: `Item NewRecipe = new Item()             {                 Id = HitId,                 RecipeName ...`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: OnAddItem"
"Local declaration uses unsupported C# expression: `Item NewRecipe = new Item()             {                 Id = HitId,                 RecipeName ...`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/SearchResultDetailViewModel.cs:115
MAUI type: OnAddItem on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

