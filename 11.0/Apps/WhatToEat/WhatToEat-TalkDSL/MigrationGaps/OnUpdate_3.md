# Migration gap — OnUpdate

- **Category:** `Other`
- **Source:** `src/WhatToEat/ViewModels/EditRecipeViewModel.cs:135`
- **Message:** Unsupported C# statement kind 'ForEachStatement': `foreach (string ingredientString in ingredientStringList)                 ingredientList.Add(new ...`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: OnUpdate"
"Unsupported C# statement kind 'ForEachStatement': `foreach (string ingredientString in ingredientStringList)                 ingredientList.Add(new ...`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/EditRecipeViewModel.cs:135
MAUI type: OnUpdate on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

