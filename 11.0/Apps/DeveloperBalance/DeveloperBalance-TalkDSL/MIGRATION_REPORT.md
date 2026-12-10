# TalkDSL MAUI Migration Report — DeveloperBalance

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/DeveloperBalance`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/DeveloperBalance/DeveloperBalance-TalkDSL`
- **Entry MVU class:** `DeveloperBalanceApp`
- **Project manifest:** `DeveloperBalanceProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **5**
- State properties migrated: **38**
- Commands migrated: **33**
- Widgets mapped: **31**
- Diagnostics: **86** gap(s), **15** warning(s), **35** info
- Style catalog: **68** resource value(s), **47** style(s)
- Resources resolved: **5**, unresolved: **0**
- Interactions hoisted: **1**

## Styles & resources

- Resolved `LayoutSpacing`
- Resolved `LayoutPadding`
- Resolved `Title2`
- Resolved `IconAdd`
- Resolved `IconClean`

## Behaviors / Effects / VSM / Triggers (hoisted to ViewModel)

- **[Trigger]** `IsEnabled` on `<AddButton>` → #isBusy (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/DeveloperBalance/Pages/MainPage.xaml:97`): IsEnabled binding → model #isBusy.

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/DeveloperBalance/DeveloperBalance-TalkDSL/MigrationGaps`

### [NuGet:Microsoft.Data.Sqlite.Core] (`DeveloperBalance.csproj`)

External NuGet package 'Microsoft.Data.Sqlite.Core' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package Microsoft.Data.Sqlite.Core — call via Cmd/Task after interop wiring."
#callCore -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'Microsoft.Data.Sqlite.Core not wired yet.'
].
```

**Host / emitter notes**

Package 'Microsoft.Data.Sqlite.Core' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "Microsoft.Data.Sqlite.Core",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: DeveloperBalance.csproj
MAUI type: Microsoft.Data.Sqlite.Core on <App>
Suggested message: #callCore
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NuGet:SQLitePCLRaw.bundle_green] (`DeveloperBalance.csproj`)

External NuGet package 'SQLitePCLRaw.bundle_green' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package SQLitePCLRaw.bundle_green — call via Cmd/Task after interop wiring."
#callBundleGreen -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'SQLitePCLRaw.bundle_green not wired yet.'
].
```

**Host / emitter notes**

Package 'SQLitePCLRaw.bundle_green' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "SQLitePCLRaw.bundle_green",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: DeveloperBalance.csproj
MAUI type: SQLitePCLRaw.bundle_green on <App>
Suggested message: #callBundleGreen
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NuGet:SQLitePCLRaw.lib.e_sqlite3] (`DeveloperBalance.csproj`)

External NuGet package 'SQLitePCLRaw.lib.e_sqlite3' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package SQLitePCLRaw.lib.e_sqlite3 — call via Cmd/Task after interop wiring."
#callESqlite3 -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'SQLitePCLRaw.lib.e_sqlite3 not wired yet.'
].
```

**Host / emitter notes**

Package 'SQLitePCLRaw.lib.e_sqlite3' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "SQLitePCLRaw.lib.e_sqlite3",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: DeveloperBalance.csproj
MAUI type: SQLitePCLRaw.lib.e_sqlite3 on <App>
Suggested message: #callESqlite3
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NuGet:SQLitePCLRaw.lib.e_sqlite3.android] (`DeveloperBalance.csproj`)

External NuGet package 'SQLitePCLRaw.lib.e_sqlite3.android' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package SQLitePCLRaw.lib.e_sqlite3.android — call via Cmd/Task after interop wiring."
#callAndroid -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'SQLitePCLRaw.lib.e_sqlite3.android not wired yet.'
].
```

**Host / emitter notes**

Package 'SQLitePCLRaw.lib.e_sqlite3.android' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "SQLitePCLRaw.lib.e_sqlite3.android",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: DeveloperBalance.csproj
MAUI type: SQLitePCLRaw.lib.e_sqlite3.android on <App>
Suggested message: #callAndroid
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NuGet:Syncfusion.Maui.Toolkit] (`DeveloperBalance.csproj`)

External NuGet package 'Syncfusion.Maui.Toolkit' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package Syncfusion.Maui.Toolkit — call via Cmd/Task after interop wiring."
#callToolkit -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'Syncfusion.Maui.Toolkit not wired yet.'
].
```

**Host / emitter notes**

Package 'Syncfusion.Maui.Toolkit' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "Syncfusion.Maui.Toolkit",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: DeveloperBalance.csproj
MAUI type: Syncfusion.Maui.Toolkit on <App>
Suggested message: #callToolkit
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Refresh] (`PageModels/MainPageModel.cs:107`)

Unsupported await expression: `await LoadData();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Refresh"
"Unsupported await expression: `await LoadData();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/MainPageModel.cs:107
MAUI type: Refresh on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NavigatedTo] (`PageModels/MainPageModel.cs:1`)

Unsupported C# statement: `_isNavigatedTo = true;`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: NavigatedTo"
"Unsupported C# statement: `_isNavigatedTo = true;`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/MainPageModel.cs:1
MAUI type: NavigatedTo on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NavigatedFrom] (`PageModels/MainPageModel.cs:1`)

Unsupported C# statement: `_isNavigatedTo = false;`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: NavigatedFrom"
"Unsupported C# statement: `_isNavigatedTo = false;`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/MainPageModel.cs:1
MAUI type: NavigatedFrom on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Appearing] (`PageModels/MainPageModel.cs:130`)

Complex conditional statement: `if (!_dataLoaded) 		{ 			await InitData(_seedDataService); 			_dataLoaded = true; 			await Refres...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Appearing"
"Complex conditional statement: `if (!_dataLoaded) 		{ 			await InitData(_seedDataService); 			_dataLoaded = true; 			await Refres...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/MainPageModel.cs:130
MAUI type: Appearing on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [TaskCompleted] (`PageModels/MainPageModel.cs:146`)

Unsupported C# statement: `OnPropertyChanged(nameof(HasCompletedTasks));`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: TaskCompleted"
"Unsupported C# statement: `OnPropertyChanged(nameof(HasCompletedTasks));`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/MainPageModel.cs:146
MAUI type: TaskCompleted on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [TaskCompleted] (`PageModels/MainPageModel.cs:147`)

Unsupported C# statement kind 'ReturnStatement': `return _taskRepository.SaveItemAsync(task);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: TaskCompleted"
"Unsupported C# statement kind 'ReturnStatement': `return _taskRepository.SaveItemAsync(task);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/MainPageModel.cs:147
MAUI type: TaskCompleted on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AddTask] (`PageModels/MainPageModel.cs:1`)

Unsupported C# statement: `Shell.Current.GoToAsync($"task");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AddTask"
"Unsupported C# statement: `Shell.Current.GoToAsync($"task");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/MainPageModel.cs:1
MAUI type: AddTask on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NavigateToProject] (`PageModels/MainPageModel.cs:1`)

Unsupported C# statement: `project is null ? null : Shell.Current.GoToAsync($"project?id={project.ID}");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: NavigateToProject"
"Unsupported C# statement: `project is null ? null : Shell.Current.GoToAsync($"project?id={project.ID}");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/MainPageModel.cs:1
MAUI type: NavigateToProject on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NavigateToTask] (`PageModels/MainPageModel.cs:1`)

Unsupported C# statement: `Shell.Current.GoToAsync($"task?id={task.ID}");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: NavigateToTask"
"Unsupported C# statement: `Shell.Current.GoToAsync($"task?id={task.ID}");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/MainPageModel.cs:1
MAUI type: NavigateToTask on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [CleanTasks] (`PageModels/MainPageModel.cs:165`)

Local declaration uses unsupported C# expression: `var completedTasks = Tasks.Where(t => t.IsCompleted).ToList();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: CleanTasks"
"Local declaration uses unsupported C# expression: `var completedTasks = Tasks.Where(t => t.IsCompleted).ToList();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/MainPageModel.cs:165
MAUI type: CleanTasks on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [CleanTasks] (`PageModels/MainPageModel.cs:166`)

Unsupported C# statement kind 'ForEachStatement': `foreach (var task in completedTasks) 		{ 			await _taskRepository.DeleteItemAsync(task); 			Tasks...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: CleanTasks"
"Unsupported C# statement kind 'ForEachStatement': `foreach (var task in completedTasks) 		{ 			await _taskRepository.DeleteItemAsync(task); 			Tasks...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/MainPageModel.cs:166
MAUI type: CleanTasks on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [CleanTasks] (`PageModels/MainPageModel.cs:172`)

Unsupported C# statement: `OnPropertyChanged(nameof(HasCompletedTasks));`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: CleanTasks"
"Unsupported C# statement: `OnPropertyChanged(nameof(HasCompletedTasks));`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/MainPageModel.cs:172
MAUI type: CleanTasks on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [CleanTasks] (`PageModels/MainPageModel.cs:173`)

Unsupported C# statement: `Tasks = new(Tasks);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: CleanTasks"
"Unsupported C# statement: `Tasks = new(Tasks);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/MainPageModel.cs:173
MAUI type: CleanTasks on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [CleanTasks] (`PageModels/MainPageModel.cs:174`)

Unsupported await expression: `await AppShell.DisplayToastAsync("All cleaned up!");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: CleanTasks"
"Unsupported await expression: `await AppShell.DisplayToastAsync("All cleaned up!");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/MainPageModel.cs:174
MAUI type: CleanTasks on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Appearing] (`PageModels/ManageMetaPageModel.cs:1`)

Unsupported C# statement: `LoadData();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Appearing"
"Unsupported C# statement: `LoadData();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:1
MAUI type: Appearing on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [SaveCategories] (`PageModels/ManageMetaPageModel.cs:44`)

Unsupported C# statement kind 'ForEachStatement': `foreach (var category in Categories) 		{ 			await _categoryRepository.SaveItemAsync(category); 		}`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: SaveCategories"
"Unsupported C# statement kind 'ForEachStatement': `foreach (var category in Categories) 		{ 			await _categoryRepository.SaveItemAsync(category); 		}`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:44
MAUI type: SaveCategories on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [SaveCategories] (`PageModels/ManageMetaPageModel.cs:49`)

Unsupported await expression: `await AppShell.DisplayToastAsync("Categories saved");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: SaveCategories"
"Unsupported await expression: `await AppShell.DisplayToastAsync("Categories saved");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:49
MAUI type: SaveCategories on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [SaveCategories] (`PageModels/ManageMetaPageModel.cs:50`)

Unsupported C# statement: `SemanticScreenReader.Announce("Categories saved");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: SaveCategories"
"Unsupported C# statement: `SemanticScreenReader.Announce("Categories saved");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:50
MAUI type: SaveCategories on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [DeleteCategory] (`PageModels/ManageMetaPageModel.cs:56`)

Unsupported C# statement: `Categories.Remove(category);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: DeleteCategory"
"Unsupported C# statement: `Categories.Remove(category);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:56
MAUI type: DeleteCategory on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [DeleteCategory] (`PageModels/ManageMetaPageModel.cs:57`)

Unsupported await expression: `await _categoryRepository.DeleteItemAsync(category);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: DeleteCategory"
"Unsupported await expression: `await _categoryRepository.DeleteItemAsync(category);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:57
MAUI type: DeleteCategory on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [DeleteCategory] (`PageModels/ManageMetaPageModel.cs:58`)

Unsupported await expression: `await AppShell.DisplayToastAsync("Category deleted");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: DeleteCategory"
"Unsupported await expression: `await AppShell.DisplayToastAsync("Category deleted");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:58
MAUI type: DeleteCategory on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [DeleteCategory] (`PageModels/ManageMetaPageModel.cs:59`)

Unsupported C# statement: `SemanticScreenReader.Announce("Category deleted");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: DeleteCategory"
"Unsupported C# statement: `SemanticScreenReader.Announce("Category deleted");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:59
MAUI type: DeleteCategory on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AddCategory] (`PageModels/ManageMetaPageModel.cs:65`)

Local declaration uses unsupported C# expression: `var category = new Category();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AddCategory"
"Local declaration uses unsupported C# expression: `var category = new Category();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:65
MAUI type: AddCategory on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AddCategory] (`PageModels/ManageMetaPageModel.cs:66`)

Unsupported C# statement: `Categories.Add(category);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AddCategory"
"Unsupported C# statement: `Categories.Add(category);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:66
MAUI type: AddCategory on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AddCategory] (`PageModels/ManageMetaPageModel.cs:67`)

Unsupported await expression: `await _categoryRepository.SaveItemAsync(category);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AddCategory"
"Unsupported await expression: `await _categoryRepository.SaveItemAsync(category);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:67
MAUI type: AddCategory on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AddCategory] (`PageModels/ManageMetaPageModel.cs:68`)

Unsupported await expression: `await AppShell.DisplayToastAsync("Category added");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AddCategory"
"Unsupported await expression: `await AppShell.DisplayToastAsync("Category added");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:68
MAUI type: AddCategory on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AddCategory] (`PageModels/ManageMetaPageModel.cs:69`)

Unsupported C# statement: `SemanticScreenReader.Announce("Category added");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AddCategory"
"Unsupported C# statement: `SemanticScreenReader.Announce("Category added");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:69
MAUI type: AddCategory on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [SaveTags] (`PageModels/ManageMetaPageModel.cs:75`)

Unsupported C# statement kind 'ForEachStatement': `foreach (var tag in Tags) 		{ 			await _tagRepository.SaveItemAsync(tag); 		}`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: SaveTags"
"Unsupported C# statement kind 'ForEachStatement': `foreach (var tag in Tags) 		{ 			await _tagRepository.SaveItemAsync(tag); 		}`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:75
MAUI type: SaveTags on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [SaveTags] (`PageModels/ManageMetaPageModel.cs:80`)

Unsupported await expression: `await AppShell.DisplayToastAsync("Tags saved");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: SaveTags"
"Unsupported await expression: `await AppShell.DisplayToastAsync("Tags saved");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:80
MAUI type: SaveTags on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [SaveTags] (`PageModels/ManageMetaPageModel.cs:81`)

Unsupported C# statement: `SemanticScreenReader.Announce("Tags saved");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: SaveTags"
"Unsupported C# statement: `SemanticScreenReader.Announce("Tags saved");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:81
MAUI type: SaveTags on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [DeleteTag] (`PageModels/ManageMetaPageModel.cs:87`)

Unsupported C# statement: `Tags.Remove(tag);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: DeleteTag"
"Unsupported C# statement: `Tags.Remove(tag);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:87
MAUI type: DeleteTag on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [DeleteTag] (`PageModels/ManageMetaPageModel.cs:88`)

Unsupported await expression: `await _tagRepository.DeleteItemAsync(tag);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: DeleteTag"
"Unsupported await expression: `await _tagRepository.DeleteItemAsync(tag);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:88
MAUI type: DeleteTag on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [DeleteTag] (`PageModels/ManageMetaPageModel.cs:89`)

Unsupported await expression: `await AppShell.DisplayToastAsync("Tag deleted");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: DeleteTag"
"Unsupported await expression: `await AppShell.DisplayToastAsync("Tag deleted");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:89
MAUI type: DeleteTag on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [DeleteTag] (`PageModels/ManageMetaPageModel.cs:90`)

Unsupported C# statement: `SemanticScreenReader.Announce("Tags deleted");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: DeleteTag"
"Unsupported C# statement: `SemanticScreenReader.Announce("Tags deleted");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:90
MAUI type: DeleteTag on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AddTag] (`PageModels/ManageMetaPageModel.cs:96`)

Local declaration uses unsupported C# expression: `var tag = new Tag();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AddTag"
"Local declaration uses unsupported C# expression: `var tag = new Tag();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:96
MAUI type: AddTag on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AddTag] (`PageModels/ManageMetaPageModel.cs:97`)

Unsupported C# statement: `Tags.Add(tag);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AddTag"
"Unsupported C# statement: `Tags.Add(tag);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:97
MAUI type: AddTag on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AddTag] (`PageModels/ManageMetaPageModel.cs:98`)

Unsupported await expression: `await _tagRepository.SaveItemAsync(tag);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AddTag"
"Unsupported await expression: `await _tagRepository.SaveItemAsync(tag);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:98
MAUI type: AddTag on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AddTag] (`PageModels/ManageMetaPageModel.cs:99`)

Unsupported await expression: `await AppShell.DisplayToastAsync("Tag added");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AddTag"
"Unsupported await expression: `await AppShell.DisplayToastAsync("Tag added");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:99
MAUI type: AddTag on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AddTag] (`PageModels/ManageMetaPageModel.cs:100`)

Unsupported C# statement: `SemanticScreenReader.Announce("Tags added");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AddTag"
"Unsupported C# statement: `SemanticScreenReader.Announce("Tags added");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:100
MAUI type: AddTag on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Reset] (`PageModels/ManageMetaPageModel.cs:106`)

Unsupported C# statement: `Preferences.Default.Remove("is_seeded");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Reset"
"Unsupported C# statement: `Preferences.Default.Remove("is_seeded");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:106
MAUI type: Reset on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Reset] (`PageModels/ManageMetaPageModel.cs:107`)

Unsupported await expression: `await _seedDataService.LoadSeedDataAsync();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Reset"
"Unsupported await expression: `await _seedDataService.LoadSeedDataAsync();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:107
MAUI type: Reset on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Reset] (`PageModels/ManageMetaPageModel.cs:108`)

Unsupported C# statement: `Preferences.Default.Set("is_seeded", true);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Reset"
"Unsupported C# statement: `Preferences.Default.Set("is_seeded", true);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:108
MAUI type: Reset on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Reset] (`PageModels/ManageMetaPageModel.cs:109`)

Unsupported await expression: `await Shell.Current.GoToAsync("//main");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Reset"
"Unsupported await expression: `await Shell.Current.GoToAsync("//main");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:109
MAUI type: Reset on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [TaskCompleted] (`PageModels/ProjectDetailPageModel.cs:183`)

Unsupported await expression: `await _taskRepository.SaveItemAsync(task);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: TaskCompleted"
"Unsupported await expression: `await _taskRepository.SaveItemAsync(task);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:183
MAUI type: TaskCompleted on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [TaskCompleted] (`PageModels/ProjectDetailPageModel.cs:184`)

Unsupported C# statement: `OnPropertyChanged(nameof(HasCompletedTasks));`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: TaskCompleted"
"Unsupported C# statement: `OnPropertyChanged(nameof(HasCompletedTasks));`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:184
MAUI type: TaskCompleted on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AddTask] (`PageModels/ProjectDetailPageModel.cs:228`)

Complex conditional statement: `if (_project is null) 		{ 			_errorHandler.HandleError( 				new Exception("Project is null. Canno...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `HandlerOrControl`

**Suggested Smalltalk**

```smalltalk
"Unmapped MAUI control/handler 'AddTask' → declare a widget kind and host case."
add: (AddTask new
    "TODO: map MAUI bindable properties to TalkDSL cascades"
    yourself);
```

**Host / emitter notes**

Add a "AddTask" branch in LiveDesktop BuildControl and in KotlinAndroid/Swift/CSharpDesktop emitters. Map props from the MAUI Handler / control; wire events to onTap:/onChange: blocks.

**Agent prompt**

```
TalkDSL MAUI migration gap (HandlerOrControl).
Source: PageModels/ProjectDetailPageModel.cs:228
MAUI type: AddTask on <AddTask>
Suggested message: #customControl
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AddTask] (`PageModels/ProjectDetailPageModel.cs:238`)

Unsupported await expression: `await Shell.Current.GoToAsync($"task", 			new ShellNavigationQueryParameters(){ 				{TaskDetailPa...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AddTask"
"Unsupported await expression: `await Shell.Current.GoToAsync($"task", 			new ShellNavigationQueryParameters(){ 				{TaskDetailPa...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:238
MAUI type: AddTask on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Delete] (`PageModels/ProjectDetailPageModel.cs:247`)

Complex conditional statement: `if (_project.IsNullOrNew()) 		{ 			await Shell.Current.GoToAsync(".."); 			return; 		}`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Delete"
"Complex conditional statement: `if (_project.IsNullOrNew()) 		{ 			await Shell.Current.GoToAsync(".."); 			return; 		}`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:247
MAUI type: Delete on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Delete] (`PageModels/ProjectDetailPageModel.cs:253`)

Unsupported await expression: `await _projectRepository.DeleteItemAsync(_project);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Delete"
"Unsupported await expression: `await _projectRepository.DeleteItemAsync(_project);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:253
MAUI type: Delete on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Delete] (`PageModels/ProjectDetailPageModel.cs:254`)

Unsupported await expression: `await Shell.Current.GoToAsync("..");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Delete"
"Unsupported await expression: `await Shell.Current.GoToAsync("..");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:254
MAUI type: Delete on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Delete] (`PageModels/ProjectDetailPageModel.cs:255`)

Unsupported await expression: `await AppShell.DisplayToastAsync("Project deleted");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Delete"
"Unsupported await expression: `await AppShell.DisplayToastAsync("Project deleted");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:255
MAUI type: Delete on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NavigateToTask] (`PageModels/ProjectDetailPageModel.cs:1`)

Unsupported C# statement: `Shell.Current.GoToAsync($"task?id={task.ID}");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: NavigateToTask"
"Unsupported C# statement: `Shell.Current.GoToAsync($"task?id={task.ID}");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:1
MAUI type: NavigateToTask on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [ToggleTag] (`PageModels/ProjectDetailPageModel.cs:265`)

Unsupported C# statement: `tag.IsSelected = !tag.IsSelected;`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: ToggleTag"
"Unsupported C# statement: `tag.IsSelected = !tag.IsSelected;`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:265
MAUI type: ToggleTag on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [ToggleTag] (`PageModels/ProjectDetailPageModel.cs:267`)

Complex conditional statement: `if (!_project.IsNullOrNew()) 		{ 			if (tag.IsSelected) 			{ 				await _tagRepository.SaveItemAsy...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: ToggleTag"
"Complex conditional statement: `if (!_project.IsNullOrNew()) 		{ 			if (tag.IsSelected) 			{ 				await _tagRepository.SaveItemAsy...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:267
MAUI type: ToggleTag on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [ToggleTag] (`PageModels/ProjectDetailPageModel.cs:279`)

Unsupported C# statement: `AllTags = new(AllTags);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: ToggleTag"
"Unsupported C# statement: `AllTags = new(AllTags);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:279
MAUI type: ToggleTag on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [ToggleTag] (`PageModels/ProjectDetailPageModel.cs:280`)

Unsupported C# statement: `SemanticScreenReader.Announce($"{tag.Title} {(tag.IsSelected ? "selected" : "unselected")}");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: ToggleTag"
"Unsupported C# statement: `SemanticScreenReader.Announce($"{tag.Title} {(tag.IsSelected ? "selected" : "unselected")}");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:280
MAUI type: ToggleTag on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [IconSelected] (`PageModels/ProjectDetailPageModel.cs:286`)

Unsupported C# statement: `SemanticScreenReader.Announce($"{icon.Description} selected");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: IconSelected"
"Unsupported C# statement: `SemanticScreenReader.Announce($"{icon.Description} selected");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:286
MAUI type: IconSelected on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [CleanTasks] (`PageModels/ProjectDetailPageModel.cs:292`)

Local declaration uses unsupported C# expression: `var completedTasks = Tasks.Where(t => t.IsCompleted).ToArray();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: CleanTasks"
"Local declaration uses unsupported C# expression: `var completedTasks = Tasks.Where(t => t.IsCompleted).ToArray();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:292
MAUI type: CleanTasks on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [CleanTasks] (`PageModels/ProjectDetailPageModel.cs:293`)

Unsupported C# statement kind 'ForEachStatement': `foreach (var task in completedTasks) 		{ 			await _taskRepository.DeleteItemAsync(task); 			Tasks...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: CleanTasks"
"Unsupported C# statement kind 'ForEachStatement': `foreach (var task in completedTasks) 		{ 			await _taskRepository.DeleteItemAsync(task); 			Tasks...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:293
MAUI type: CleanTasks on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [CleanTasks] (`PageModels/ProjectDetailPageModel.cs:299`)

Unsupported C# statement: `Tasks = new(Tasks);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: CleanTasks"
"Unsupported C# statement: `Tasks = new(Tasks);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:299
MAUI type: CleanTasks on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [CleanTasks] (`PageModels/ProjectDetailPageModel.cs:300`)

Unsupported C# statement: `OnPropertyChanged(nameof(HasCompletedTasks));`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: CleanTasks"
"Unsupported C# statement: `OnPropertyChanged(nameof(HasCompletedTasks));`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:300
MAUI type: CleanTasks on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [CleanTasks] (`PageModels/ProjectDetailPageModel.cs:301`)

Unsupported await expression: `await AppShell.DisplayToastAsync("All cleaned up!");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: CleanTasks"
"Unsupported await expression: `await AppShell.DisplayToastAsync("All cleaned up!");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:301
MAUI type: CleanTasks on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [SelectionChanged] (`PageModels/ProjectDetailPageModel.cs:307`)

Complex conditional statement: `if (parameter is IEnumerable<object> enumerableParameter) 		{ 			var currentSelection = enumerabl...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: SelectionChanged"
"Complex conditional statement: `if (parameter is IEnumerable<object> enumerableParameter) 		{ 			var currentSelection = enumerabl...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:307
MAUI type: SelectionChanged on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Appearing] (`PageModels/ProjectListPageModel.cs:27`)

Unsupported C# statement: `Projects = await _projectRepository.ListAsync();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Appearing"
"Unsupported C# statement: `Projects = await _projectRepository.ListAsync();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectListPageModel.cs:27
MAUI type: Appearing on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NavigateToProject] (`PageModels/ProjectListPageModel.cs:1`)

Unsupported C# statement: `project is null ? null : Shell.Current.GoToAsync($"project?id={project.ID}");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: NavigateToProject"
"Unsupported C# statement: `project is null ? null : Shell.Current.GoToAsync($"project?id={project.ID}");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectListPageModel.cs:1
MAUI type: NavigateToProject on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AddProject] (`PageModels/ProjectListPageModel.cs:37`)

Unsupported await expression: `await Shell.Current.GoToAsync($"project");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AddProject"
"Unsupported await expression: `await Shell.Current.GoToAsync($"project");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectListPageModel.cs:37
MAUI type: AddProject on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Delete] (`PageModels/TaskDetailPageModel.cs:156`)

Complex conditional statement: `if (_task is null || Project is null) 		{ 			_errorHandler.HandleError( 				new Exception("Task i...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `HandlerOrControl`

**Suggested Smalltalk**

```smalltalk
"Unmapped MAUI control/handler 'Delete' → declare a widget kind and host case."
add: (Delete new
    "TODO: map MAUI bindable properties to TalkDSL cascades"
    yourself);
```

**Host / emitter notes**

Add a "Delete" branch in LiveDesktop BuildControl and in KotlinAndroid/Swift/CSharpDesktop emitters. Map props from the MAUI Handler / control; wire events to onTap:/onChange: blocks.

**Agent prompt**

```
TalkDSL MAUI migration gap (HandlerOrControl).
Source: PageModels/TaskDetailPageModel.cs:156
MAUI type: Delete on <Delete>
Suggested message: #customControl
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Delete] (`PageModels/TaskDetailPageModel.cs:164`)

Complex conditional statement: `if (Project.Tasks.Contains(_task)) 			Project.Tasks.Remove(_task);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Delete"
"Complex conditional statement: `if (Project.Tasks.Contains(_task)) 			Project.Tasks.Remove(_task);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/TaskDetailPageModel.cs:164
MAUI type: Delete on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Delete] (`PageModels/TaskDetailPageModel.cs:167`)

Complex conditional statement: `if (_task.ID > 0) 			await _taskRepository.DeleteItemAsync(_task);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Delete"
"Complex conditional statement: `if (_task.ID > 0) 			await _taskRepository.DeleteItemAsync(_task);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/TaskDetailPageModel.cs:167
MAUI type: Delete on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Delete] (`PageModels/TaskDetailPageModel.cs:170`)

Unsupported await expression: `await Shell.Current.GoToAsync("..?refresh=true");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Delete"
"Unsupported await expression: `await Shell.Current.GoToAsync("..?refresh=true");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/TaskDetailPageModel.cs:170
MAUI type: Delete on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Delete] (`PageModels/TaskDetailPageModel.cs:171`)

Unsupported await expression: `await AppShell.DisplayToastAsync("Task deleted");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Delete"
"Unsupported await expression: `await AppShell.DisplayToastAsync("Task deleted");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: PageModels/TaskDetailPageModel.cs:171
MAUI type: Delete on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [SfPullToRefresh] (`Pages/MainPage.xaml:36`)

MAUI control <SfPullToRefresh> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: SfPullToRefresh"
"MAUI control <SfPullToRefresh> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/MainPage.xaml:36
MAUI type: SfPullToRefresh on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AddButton] (`Pages/MainPage.xaml:97`)

MAUI control <AddButton> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AddButton"
"MAUI control <AddButton> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/MainPage.xaml:97
MAUI type: AddButton on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [SfTextInputLayout] (`Pages/ProjectDetailPage.xaml:27`)

MAUI control <SfTextInputLayout> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: SfTextInputLayout"
"MAUI control <SfTextInputLayout> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/ProjectDetailPage.xaml:27
MAUI type: SfTextInputLayout on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [SfTextInputLayout] (`Pages/ProjectDetailPage.xaml:33`)

MAUI control <SfTextInputLayout> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: SfTextInputLayout"
"MAUI control <SfTextInputLayout> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/ProjectDetailPage.xaml:33
MAUI type: SfTextInputLayout on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [SfTextInputLayout] (`Pages/ProjectDetailPage.xaml:39`)

MAUI control <SfTextInputLayout> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: SfTextInputLayout"
"MAUI control <SfTextInputLayout> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/ProjectDetailPage.xaml:39
MAUI type: SfTextInputLayout on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AddButton] (`Pages/ProjectDetailPage.xaml:185`)

MAUI control <AddButton> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AddButton"
"MAUI control <AddButton> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/ProjectDetailPage.xaml:185
MAUI type: AddButton on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AddButton] (`Pages/ProjectListPage.xaml:46`)

MAUI control <AddButton> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AddButton"
"MAUI control <AddButton> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/ProjectListPage.xaml:46
MAUI type: AddButton on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [SfTextInputLayout] (`Pages/TaskDetailPage.xaml:24`)

MAUI control <SfTextInputLayout> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: SfTextInputLayout"
"MAUI control <SfTextInputLayout> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/TaskDetailPage.xaml:24
MAUI type: SfTextInputLayout on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [SfTextInputLayout] (`Pages/TaskDetailPage.xaml:30`)

MAUI control <SfTextInputLayout> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: SfTextInputLayout"
"MAUI control <SfTextInputLayout> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/TaskDetailPage.xaml:30
MAUI type: SfTextInputLayout on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [SfTextInputLayout] (`Pages/TaskDetailPage.xaml:38`)

MAUI control <SfTextInputLayout> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: SfTextInputLayout"
"MAUI control <SfTextInputLayout> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/TaskDetailPage.xaml:38
MAUI type: SfTextInputLayout on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[Button]** (`Pages/Controls/AddButton.xaml:2`): Skipping XAML root <Button>; migrates ContentPage / *Page roots (not Shell/ContentView).
- **[Border]** (`Pages/Controls/CategoryChart.xaml:2`): Skipping XAML root <Border>; migrates ContentPage / *Page roots (not Shell/ContentView).
- **[Border]** (`Pages/Controls/ProjectCardView.xaml:2`): Skipping XAML root <Border>; migrates ContentPage / *Page roots (not Shell/ContentView).
- **[Border]** (`Pages/Controls/TagView.xaml:2`): Skipping XAML root <Border>; migrates ContentPage / *Page roots (not Shell/ContentView).
- **[Border]** (`Pages/Controls/TaskView.xaml:2`): Skipping XAML root <Border>; migrates ContentPage / *Page roots (not Shell/ContentView).
- **[Grid]** (`Pages/MainPage.xaml:35`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/ManageMetaPage.xaml:85`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/ManageMetaPage.xaml:128`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/ProjectDetailPage.xaml:24`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[CollectionView.ItemTemplate]** (`Pages/ProjectDetailPage.xaml:53`): Custom <CollectionView.ItemTemplate> simplified to TalkDSL ListView string rows. _Suggestion: For rich row layouts, map over the collection in view:dispatch: or extend ListView._
- **[CollectionView.ItemTemplate]** (`Pages/ProjectDetailPage.xaml:105`): Custom <CollectionView.ItemTemplate> simplified to TalkDSL ListView string rows. _Suggestion: For rich row layouts, map over the collection in view:dispatch: or extend ListView._
- **[Grid]** (`Pages/ProjectDetailPage.xaml:156`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/ProjectListPage.xaml:21`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[CollectionView.ItemTemplate]** (`Pages/ProjectListPage.xaml:22`): Custom <CollectionView.ItemTemplate> simplified to TalkDSL ListView string rows. _Suggestion: For rich row layouts, map over the collection in view:dispatch: or extend ListView._
- **[Grid]** (`Pages/TaskDetailPage.xaml:21`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[NuGet:CommunityToolkit.Maui]** (`DeveloperBalance.csproj`): External NuGet package 'CommunityToolkit.Maui' is not automatically migrated. _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[PlatformFiles]** (`Platforms/`): Found 20 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[ConfigureMauiHandlers]** (`MauiProgram.cs`): Dropped ConfigureMauiHandlers. The migrated module has no Microsoft.Maui handler registrations.
- **[Save]** (`PageModels/ProjectDetailPageModel.cs:190`): Complex conditional statement: `if (_project is null) 		{ 			_errorHandler.HandleError( 				new Exception("Project is null. Canno...` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[Save]** (`PageModels/ProjectDetailPageModel.cs:198`): Unsupported C# statement: `_project.Name = Name;` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[Save]** (`PageModels/ProjectDetailPageModel.cs:199`): Unsupported C# statement: `_project.Description = Description;` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[Save]** (`PageModels/ProjectDetailPageModel.cs:200`): Unsupported C# statement: `_project.CategoryID = Category?.ID ?? 0;` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[Save]** (`PageModels/ProjectDetailPageModel.cs:201`): Unsupported C# statement: `_project.Icon = Icon.Icon ?? FluentUI.ribbon_24_regular;` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[Save]** (`PageModels/ProjectDetailPageModel.cs:202`): Unsupported await expression: `await _projectRepository.SaveItemAsync(_project);` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[Save]** (`PageModels/ProjectDetailPageModel.cs:204`): Unsupported C# statement kind 'ForEachStatement': `foreach (var tag in AllTags) 		{ 			if (tag.IsSelected) 			{ 				await _tagRepository.SaveItemAsy...` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[Save]** (`PageModels/ProjectDetailPageModel.cs:212`): Unsupported C# statement kind 'ForEachStatement': `foreach (var task in _project.Tasks) 		{ 			if (task.ID == 0) 			{ 				task.ProjectID = _project....` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[Save]** (`PageModels/ProjectDetailPageModel.cs:221`): Unsupported await expression: `await Shell.Current.GoToAsync("..");` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[Save]** (`PageModels/ProjectDetailPageModel.cs:222`): Unsupported await expression: `await AppShell.DisplayToastAsync("Project saved");` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[Save]** (`PageModels/TaskDetailPageModel.cs:124`): Complex conditional statement: `if (_task is null) 		{ 			_errorHandler.HandleError( 				new Exception("Task or project is null. ...` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[Save]** (`PageModels/TaskDetailPageModel.cs:132`): Unsupported C# statement: `_task.Title = Title;` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[Save]** (`PageModels/TaskDetailPageModel.cs:134`): Local declaration uses unsupported C# expression: `int projectId = Project?.ID ?? 0;` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[Save]** (`PageModels/TaskDetailPageModel.cs:136`): Complex conditional statement: `if (Projects.Count > SelectedProjectIndex && SelectedProjectIndex >= 0) 			_task.ProjectID = proj...` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[Save]** (`PageModels/TaskDetailPageModel.cs:139`): Unsupported C# statement: `_task.IsCompleted = IsCompleted;` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[Save]** (`PageModels/TaskDetailPageModel.cs:141`): Complex conditional statement: `if (Project?.ID == projectId && !Project.Tasks.Contains(_task)) 			Project.Tasks.Add(_task);` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[Save]** (`PageModels/TaskDetailPageModel.cs:144`): Complex conditional statement: `if (_task.ProjectID > 0) 			_taskRepository.SaveItemAsync(_task).FireAndForgetSafeAsync(_errorHan...` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[Save]** (`PageModels/TaskDetailPageModel.cs:147`): Unsupported await expression: `await Shell.Current.GoToAsync("..?refresh=true");` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[Save]** (`PageModels/TaskDetailPageModel.cs:149`): Complex conditional statement: `if (_task.ID > 0) 			await AppShell.DisplayToastAsync("Task saved");` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[AppShell]** (`AppShell.xaml`): AppShell defines 3 ShellContent routes; multi-page Shell navigation is not automatically wired in MVP. _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[MainPage]** (`Pages/MainPage.xaml`): Paired ContentPage 'MainPage' with ViewModel 'MainPageModel' (8 state properties, 9 commands).
- **[ManageMetaPage]** (`Pages/ManageMetaPage.xaml`): Paired ContentPage 'ManageMetaPage' with ViewModel 'ManageMetaPageModel' (2 state properties, 8 commands).
- **[ProjectDetailPage]** (`Pages/ProjectDetailPage.xaml`): Paired ContentPage 'ProjectDetailPage' with ViewModel 'ProjectDetailPageModel' (11 state properties, 9 commands).
- **[ProjectListPage]** (`Pages/ProjectListPage.xaml`): Paired ContentPage 'ProjectListPage' with ViewModel 'ProjectListPageModel' (2 state properties, 3 commands).
- **[TaskDetailPage]** (`Pages/TaskDetailPage.xaml`): Paired ContentPage 'TaskDetailPage' with ViewModel 'TaskDetailPageModel' (6 state properties, 2 commands).
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/DeveloperBalance`): Loaded 68 resource value(s) and 47 style(s) for MAUI visual parity.
- **[MauiInteractionHoister]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/DeveloperBalance`): Hoisted 1 Behavior/Effect/VSM/Trigger/gesture attachment(s) into ViewModel state/commands.
- **[Grid.StackedCell]** (`Pages/MainPage.xaml:36`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid.StackedCell]** (`Pages/ProjectDetailPage.xaml:25`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid.StackedCell]** (`Pages/ProjectDetailPage.xaml:157`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid.StackedCell]** (`Pages/ProjectListPage.xaml:22`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/DeveloperBalance/DeveloperBalance-TalkDSL`): Verified DeveloperBalanceApp parses cleanly and evaluates init + view:dispatch: (a VerticalStack(children: 1)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/DeveloperBalance/DeveloperBalance-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/DeveloperBalance/DeveloperBalance-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
