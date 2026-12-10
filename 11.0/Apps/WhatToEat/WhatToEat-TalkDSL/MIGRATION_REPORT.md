# TalkDSL MAUI Migration Report — WhatToEat

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WhatToEat`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WhatToEat/WhatToEat-TalkDSL`
- **Entry MVU class:** `StartingPageApp`
- **Project manifest:** `WhatToEatProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **8**
- State properties migrated: **78**
- Commands migrated: **21**
- Widgets mapped: **119**
- Diagnostics: **34** gap(s), **21** warning(s), **17** info
- Style catalog: **2** resource value(s), **11** style(s)
- Resources resolved: **3**, unresolved: **0**
- Interactions hoisted: **2**

## Styles & resources

- Resolved `RecipeItemLabelStyle`
- Resolved `RecipeNameStyle`
- Resolved `RecipeCategoryButtonStyle`

## Behaviors / Effects / VSM / Triggers (hoisted to ViewModel)

- **[VisualState]** `VisualStateManager` on `<Button>` → #setButtonState (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WhatToEat/src/WhatToEat/Views/EditRecipePage.xaml:68`): VisualStateManager → model #buttonState with 2 state(s).
- **[VisualState]** `VisualStateManager` on `<Button>` → #setButtonState (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WhatToEat/src/WhatToEat/Views/NewRecipePage.xaml:65`): VisualStateManager → model #buttonState with 2 state(s).

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WhatToEat/WhatToEat-TalkDSL/MigrationGaps`

### [OnUpdate] (`src/WhatToEat/ViewModels/EditRecipeViewModel.cs:133`)

Local declaration uses unsupported C# expression: `List<Ingredient> ingredientList = new List<Ingredient>();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnUpdate"
"Local declaration uses unsupported C# expression: `List<Ingredient> ingredientList = new List<Ingredient>();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/EditRecipeViewModel.cs:133
MAUI type: OnUpdate on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnUpdate] (`src/WhatToEat/ViewModels/EditRecipeViewModel.cs:134`)

Local declaration uses unsupported C# expression: `string[] ingredientStringList = Ingredients.Split(new string[] { "\n" }, StringSplitOptions.Remov...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnUpdate"
"Local declaration uses unsupported C# expression: `string[] ingredientStringList = Ingredients.Split(new string[] { "\n" }, StringSplitOptions.Remov...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/EditRecipeViewModel.cs:134
MAUI type: OnUpdate on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnUpdate] (`src/WhatToEat/ViewModels/EditRecipeViewModel.cs:135`)

Unsupported C# statement kind 'ForEachStatement': `foreach (string ingredientString in ingredientStringList)                 ingredientList.Add(new ...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnUpdate"
"Unsupported C# statement kind 'ForEachStatement': `foreach (string ingredientString in ingredientStringList)                 ingredientList.Add(new ...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/EditRecipeViewModel.cs:135
MAUI type: OnUpdate on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnUpdate] (`src/WhatToEat/ViewModels/EditRecipeViewModel.cs:138`)

Local declaration uses unsupported C# expression: `Item NewRecipe = new Item()             {                 Id = _id,                 RecipeName = ...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnUpdate"
"Local declaration uses unsupported C# expression: `Item NewRecipe = new Item()             {                 Id = _id,                 RecipeName = ...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/EditRecipeViewModel.cs:138
MAUI type: OnUpdate on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnUpdate] (`src/WhatToEat/ViewModels/EditRecipeViewModel.cs:150`)

Unsupported await expression: `await DataStore.UpdateItemAsync(NewRecipe);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnUpdate"
"Unsupported await expression: `await DataStore.UpdateItemAsync(NewRecipe);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/EditRecipeViewModel.cs:150
MAUI type: OnUpdate on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnUpdate] (`src/WhatToEat/ViewModels/EditRecipeViewModel.cs:152`)

Unsupported C# statement: `SemanticScreenReader.Announce(RecipeName + " recipe updated.");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnUpdate"
"Unsupported C# statement: `SemanticScreenReader.Announce(RecipeName + " recipe updated.");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/EditRecipeViewModel.cs:152
MAUI type: OnUpdate on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnUpdate] (`src/WhatToEat/ViewModels/EditRecipeViewModel.cs:154`)

Unsupported await expression: `await Shell.Current.GoToAsync("..");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnUpdate"
"Unsupported await expression: `await Shell.Current.GoToAsync("..");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/EditRecipeViewModel.cs:154
MAUI type: OnUpdate on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnDelete] (`src/WhatToEat/ViewModels/EditRecipeViewModel.cs:124`)

Unsupported await expression: `await DataStore.DeleteItemAsync(_id);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnDelete"
"Unsupported await expression: `await DataStore.DeleteItemAsync(_id);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/EditRecipeViewModel.cs:124
MAUI type: OnDelete on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnDelete] (`src/WhatToEat/ViewModels/EditRecipeViewModel.cs:126`)

Unsupported C# statement: `SemanticScreenReader.Announce(RecipeName + " recipe deleted.");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnDelete"
"Unsupported C# statement: `SemanticScreenReader.Announce(RecipeName + " recipe deleted.");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/EditRecipeViewModel.cs:126
MAUI type: OnDelete on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnDelete] (`src/WhatToEat/ViewModels/EditRecipeViewModel.cs:128`)

Unsupported await expression: `await Shell.Current.GoToAsync("../..");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnDelete"
"Unsupported await expression: `await Shell.Current.GoToAsync("../..");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/EditRecipeViewModel.cs:128
MAUI type: OnDelete on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnCancel] (`src/WhatToEat/ViewModels/EditRecipeViewModel.cs:119`)

Unsupported await expression: `await Shell.Current.GoToAsync("..");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnCancel"
"Unsupported await expression: `await Shell.Current.GoToAsync("..");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/EditRecipeViewModel.cs:119
MAUI type: OnCancel on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [LoadItemsCommand] (`src/WhatToEat/ViewModels/MyRecipesViewModel.cs:1`)

Unsupported await expression: `await ExecuteLoadItemsCommand();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: LoadItemsCommand"
"Unsupported await expression: `await ExecuteLoadItemsCommand();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/MyRecipesViewModel.cs:1
MAUI type: LoadItemsCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnNewRecipe] (`src/WhatToEat/ViewModels/MyRecipesViewModel.cs:70`)

Unsupported await expression: `await Shell.Current.GoToAsync(nameof(NewRecipePage));`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnNewRecipe"
"Unsupported await expression: `await Shell.Current.GoToAsync(nameof(NewRecipePage));`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/MyRecipesViewModel.cs:70
MAUI type: OnNewRecipe on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnItemSelected] (`src/WhatToEat/ViewModels/MyRecipesViewModel.cs:75`)

Complex conditional statement: `if (item == null)                 return;`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnItemSelected"
"Complex conditional statement: `if (item == null)                 return;`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/MyRecipesViewModel.cs:75
MAUI type: OnItemSelected on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnItemSelected] (`src/WhatToEat/ViewModels/MyRecipesViewModel.cs:79`)

Unsupported await expression: `await Shell.Current.GoToAsync($"{nameof(RecipeDetailPage)}?{nameof(RecipeDetailViewModel.ItemId)}...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnItemSelected"
"Unsupported await expression: `await Shell.Current.GoToAsync($"{nameof(RecipeDetailPage)}?{nameof(RecipeDetailViewModel.ItemId)}...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/MyRecipesViewModel.cs:79
MAUI type: OnItemSelected on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnSave] (`src/WhatToEat/ViewModels/NewRecipeViewModel.cs:81`)

Local declaration uses unsupported C# expression: `List<Ingredient> ingredientList = new List<Ingredient>();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnSave"
"Local declaration uses unsupported C# expression: `List<Ingredient> ingredientList = new List<Ingredient>();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/NewRecipeViewModel.cs:81
MAUI type: OnSave on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnSave] (`src/WhatToEat/ViewModels/NewRecipeViewModel.cs:82`)

Local declaration uses unsupported C# expression: `string[] ingredientStringList = (Ingredients ?? string.Empty).Split(new string[] { "\n" }, String...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnSave"
"Local declaration uses unsupported C# expression: `string[] ingredientStringList = (Ingredients ?? string.Empty).Split(new string[] { "\n" }, String...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/NewRecipeViewModel.cs:82
MAUI type: OnSave on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnSave] (`src/WhatToEat/ViewModels/NewRecipeViewModel.cs:83`)

Unsupported C# statement kind 'ForEachStatement': `foreach (string ingredientString in ingredientStringList) 				ingredientList.Add(new Ingredient {...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnSave"
"Unsupported C# statement kind 'ForEachStatement': `foreach (string ingredientString in ingredientStringList) 				ingredientList.Add(new Ingredient {...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/NewRecipeViewModel.cs:83
MAUI type: OnSave on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnSave] (`src/WhatToEat/ViewModels/NewRecipeViewModel.cs:86`)

Local declaration uses unsupported C# expression: `Item NewRecipe = new Item()             {                 Id = Guid.NewGuid().ToString(),        ...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnSave"
"Local declaration uses unsupported C# expression: `Item NewRecipe = new Item()             {                 Id = Guid.NewGuid().ToString(),        ...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/NewRecipeViewModel.cs:86
MAUI type: OnSave on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnSave] (`src/WhatToEat/ViewModels/NewRecipeViewModel.cs:98`)

Unsupported await expression: `await DataStore.AddItemAsync(NewRecipe);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnSave"
"Unsupported await expression: `await DataStore.AddItemAsync(NewRecipe);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/NewRecipeViewModel.cs:98
MAUI type: OnSave on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnSave] (`src/WhatToEat/ViewModels/NewRecipeViewModel.cs:100`)

Unsupported C# statement: `SemanticScreenReader.Announce(RecipeName + " recipe added.");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnSave"
"Unsupported C# statement: `SemanticScreenReader.Announce(RecipeName + " recipe added.");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/NewRecipeViewModel.cs:100
MAUI type: OnSave on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnSave] (`src/WhatToEat/ViewModels/NewRecipeViewModel.cs:103`)

Unsupported await expression: `await Shell.Current.GoToAsync("..");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnSave"
"Unsupported await expression: `await Shell.Current.GoToAsync("..");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/NewRecipeViewModel.cs:103
MAUI type: OnSave on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnCancel] (`src/WhatToEat/ViewModels/NewRecipeViewModel.cs:76`)

Unsupported await expression: `await Shell.Current.GoToAsync("..");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnCancel"
"Unsupported await expression: `await Shell.Current.GoToAsync("..");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/NewRecipeViewModel.cs:76
MAUI type: OnCancel on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnEditRecipe] (`src/WhatToEat/ViewModels/RecipeDetailViewModel.cs:197`)

Unsupported await expression: `await Shell.Current.GoToAsync($"{nameof(EditRecipePage)}?{nameof(EditRecipeViewModel.Id)}={_itemI...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnEditRecipe"
"Unsupported await expression: `await Shell.Current.GoToAsync($"{nameof(EditRecipePage)}?{nameof(EditRecipeViewModel.Id)}={_itemI...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/RecipeDetailViewModel.cs:197
MAUI type: OnEditRecipe on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [TapCommand] (`src/WhatToEat/ViewModels/SearchResultDetailViewModel.cs:1`)

Unsupported await expression: `await Launcher.OpenAsync(url);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: TapCommand"
"Unsupported await expression: `await Launcher.OpenAsync(url);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/SearchResultDetailViewModel.cs:1
MAUI type: TapCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnAddItem] (`src/WhatToEat/ViewModels/SearchResultDetailViewModel.cs:111`)

Local declaration uses unsupported C# expression: `List<Ingredient> ingredientList = new List<Ingredient>();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnAddItem"
"Local declaration uses unsupported C# expression: `List<Ingredient> ingredientList = new List<Ingredient>();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/SearchResultDetailViewModel.cs:111
MAUI type: OnAddItem on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnAddItem] (`src/WhatToEat/ViewModels/SearchResultDetailViewModel.cs:112`)

Unsupported C# statement kind 'ForEachStatement': `foreach (string ingredientString in Ingredients)                 ingredientList.Add(new Ingredien...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnAddItem"
"Unsupported C# statement kind 'ForEachStatement': `foreach (string ingredientString in Ingredients)                 ingredientList.Add(new Ingredien...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/SearchResultDetailViewModel.cs:112
MAUI type: OnAddItem on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnAddItem] (`src/WhatToEat/ViewModels/SearchResultDetailViewModel.cs:115`)

Local declaration uses unsupported C# expression: `Item NewRecipe = new Item()             {                 Id = HitId,                 RecipeName ...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnAddItem"
"Local declaration uses unsupported C# expression: `Item NewRecipe = new Item()             {                 Id = HitId,                 RecipeName ...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/SearchResultDetailViewModel.cs:115
MAUI type: OnAddItem on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnAddItem] (`src/WhatToEat/ViewModels/SearchResultDetailViewModel.cs:125`)

Unsupported await expression: `await DataStore.AddItemAsync(NewRecipe);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnAddItem"
"Unsupported await expression: `await DataStore.AddItemAsync(NewRecipe);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/SearchResultDetailViewModel.cs:125
MAUI type: OnAddItem on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnItemSelected] (`src/WhatToEat/ViewModels/SearchResultsViewModel.cs:130`)

Complex conditional statement: `if (hit == null)                 return;`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnItemSelected"
"Complex conditional statement: `if (hit == null)                 return;`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/SearchResultsViewModel.cs:130
MAUI type: OnItemSelected on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OnItemSelected] (`src/WhatToEat/ViewModels/SearchResultsViewModel.cs:134`)

Unsupported await expression: `await Shell.Current.GoToAsync($"{nameof(SearchResultDetailPage)}?HitId={hit.Id}");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OnItemSelected"
"Unsupported await expression: `await Shell.Current.GoToAsync($"{nameof(SearchResultDetailPage)}?HitId={hit.Id}");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/SearchResultsViewModel.cs:134
MAUI type: OnItemSelected on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [SearchCommand] (`src/WhatToEat/ViewModels/SearchResultsViewModel.cs:1`)

Unsupported await expression: `await OnSearch();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: SearchCommand"
"Unsupported await expression: `await OnSearch();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/SearchResultsViewModel.cs:1
MAUI type: SearchCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [SearchCommand] (`src/WhatToEat/ViewModels/StartingPageViewModel.cs:1`)

Unsupported await expression: `await OnSearch();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: SearchCommand"
"Unsupported await expression: `await OnSearch();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/StartingPageViewModel.cs:1
MAUI type: SearchCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [FilteredSearchCommand] (`src/WhatToEat/ViewModels/StartingPageViewModel.cs:1`)

Unsupported await expression: `await OnSearch(filter);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: FilteredSearchCommand"
"Unsupported await expression: `await OnSearch(filter);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/WhatToEat/ViewModels/StartingPageViewModel.cs:1
MAUI type: FilteredSearchCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[OnValueChanged]** (`src/WhatToEat/Views/EditRecipePage.xaml.cs`): Code-behind event handler 'OnValueChanged' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[OnValueChanged]** (`src/WhatToEat/Views/NewRecipePage.xaml.cs`): Code-behind event handler 'OnValueChanged' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[OnImageHandlerChanged]** (`src/WhatToEat/Views/SearchResultsPage.xaml.cs`): Code-behind event handler 'OnImageHandlerChanged' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[EditItemPage]** (`src/WhatToEat/Views/EditItemPage.xaml`): No matching ViewModel found for 'EditItemPage'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`src/WhatToEat/Views/EditItemPage.xaml:8`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`src/WhatToEat/Views/EditRecipePage.xaml:8`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`src/WhatToEat/Views/EditRecipePage.xaml:37`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`src/WhatToEat/Views/EditRecipePage.xaml:48`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[CarouselView.ItemTemplate]** (`src/WhatToEat/Views/MyRecipesPage.xaml:19`): Custom <CarouselView.ItemTemplate> simplified to TalkDSL ListView string rows. _Suggestion: For rich row layouts, map over the collection in view:dispatch: or extend ListView._
- **[Grid]** (`src/WhatToEat/Views/NewRecipePage.xaml:9`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`src/WhatToEat/Views/NewRecipePage.xaml:38`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`src/WhatToEat/Views/NewRecipePage.xaml:49`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`src/WhatToEat/Views/RecipeDetailPage.xaml:9`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`src/WhatToEat/Views/RecipeDetailPage.xaml:17`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`src/WhatToEat/Views/RecipeDetailPage.xaml:53`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`src/WhatToEat/Views/SearchResultDetailPage.xaml:9`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`src/WhatToEat/Views/SearchResultDetailPage.xaml:18`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`src/WhatToEat/Views/SearchResultsPage.xaml:9`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[CollectionView.ItemTemplate]** (`src/WhatToEat/Views/SearchResultsPage.xaml:20`): Custom <CollectionView.ItemTemplate> simplified to TalkDSL ListView string rows. _Suggestion: For rich row layouts, map over the collection in view:dispatch: or extend ListView._
- **[Grid]** (`src/WhatToEat/Views/StartingPage.xaml:8`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`src/WhatToEat/Views/StartingPage.xaml:30`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[FlyoutChrome]** (`src/WhatToEat/App.xaml.cs`): Moved platform status-bar calls out of DependencyService / MAUI handlers into FlyoutChrome platform extensions (.ios.st, .android.st, .macos.st, .win.st) and talkdsl.interop.json static templates.
- **[ConfigureMauiHandlers]** (`src/WhatToEat/MauiProgram.cs`): Dropped ConfigureMauiHandlers. The migrated module has no Microsoft.Maui handler registrations.
- **[FlyoutChrome]** (`src/WhatToEat/ViewModels/BaseViewModel.cs`): Moved platform status-bar calls out of DependencyService / MAUI handlers into FlyoutChrome platform extensions (.ios.st, .android.st, .macos.st, .win.st) and talkdsl.interop.json static templates.
- **[AppShell]** (`src/WhatToEat/AppShell.xaml`): AppShell defines 2 ShellContent routes; multi-page Shell navigation is not automatically wired in MVP. _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[EditRecipePage]** (`src/WhatToEat/Views/EditRecipePage.xaml`): Paired ContentPage 'EditRecipePage' with ViewModel 'EditRecipeViewModel' (7 state properties, 3 commands).
- **[MyRecipesPage]** (`src/WhatToEat/Views/MyRecipesPage.xaml`): Paired ContentPage 'MyRecipesPage' with ViewModel 'MyRecipesViewModel' (2 state properties, 3 commands).
- **[NewRecipePage]** (`src/WhatToEat/Views/NewRecipePage.xaml`): Paired ContentPage 'NewRecipePage' with ViewModel 'NewRecipeViewModel' (7 state properties, 2 commands).
- **[RecipeDetailPage]** (`src/WhatToEat/Views/RecipeDetailPage.xaml`): Paired ContentPage 'RecipeDetailPage' with ViewModel 'RecipeDetailViewModel' (16 state properties, 1 commands).
- **[SearchResultDetailPage]** (`src/WhatToEat/Views/SearchResultDetailPage.xaml`): Paired ContentPage 'SearchResultDetailPage' with ViewModel 'SearchResultDetailViewModel' (12 state properties, 2 commands).
- **[SearchResultsPage]** (`src/WhatToEat/Views/SearchResultsPage.xaml`): Paired ContentPage 'SearchResultsPage' with ViewModel 'SearchResultsViewModel' (6 state properties, 2 commands).
- **[StartingPage]** (`src/WhatToEat/Views/StartingPage.xaml`): Paired ContentPage 'StartingPage' with ViewModel 'StartingPageViewModel' (2 state properties, 2 commands).
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WhatToEat`): Loaded 2 resource value(s) and 11 style(s) for MAUI visual parity.
- **[MauiInteractionHoister]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WhatToEat`): Hoisted 2 Behavior/Effect/VSM/Trigger/gesture attachment(s) into ViewModel state/commands.
- **[CarouselView]** (`src/WhatToEat/Views/MyRecipesPage.xaml:19`): MAUI <CarouselView> composed as ListView (peek/snap approximated; MediaElement rows are titles until a media host exists). _Suggestion: Seed #itemSource strings in init; optional later: horizontal pager host or rich row widgets._
- **[Grid.StackedCell]** (`src/WhatToEat/Views/RecipeDetailPage.xaml:18`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid.StackedCell]** (`src/WhatToEat/Views/SearchResultDetailPage.xaml:19`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WhatToEat/WhatToEat-TalkDSL`): Verified StartingPageApp parses cleanly and evaluates init + view:dispatch: (a ScrollView(children: 1)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WhatToEat/WhatToEat-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WhatToEat/WhatToEat-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
