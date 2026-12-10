# TalkDSL MAUI Migration Report — TodoSQLite

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Data/TodoSQLite/TodoSQLite`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Data/TodoSQLite/TodoSQLite-TalkDSL`
- **Entry MVU class:** `TodoListPageApp`
- **Project manifest:** `TodoSQLiteProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **2**
- State properties migrated: **8**
- Commands migrated: **0**
- Widgets mapped: **30**
- Diagnostics: **3** gap(s), **5** warning(s), **3** info
- Style catalog: **53** resource value(s), **67** style(s)
- Resources resolved: **10**, unresolved: **0**
- Interactions hoisted: **0**

## Styles & resources

- Resolved `TodoCard`
- Resolved `FieldLabel`
- Resolved `Caption`
- Resolved `White`
- Resolved `DangerButton`
- Resolved `QuietButton`
- Resolved `SourceIcon`
- Resolved `SourceLabel`
- Resolved `TodoTitle`
- Resolved `Lead`

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Data/TodoSQLite/TodoSQLite-TalkDSL/MigrationGaps`

### [NuGet:sqlite-net-pcl] (`TodoSQLite.csproj`)

External NuGet package 'sqlite-net-pcl' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package sqlite-net-pcl — call via Cmd/Task after interop wiring."
#callSqlitenetpcl -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'sqlite-net-pcl not wired yet.'
].
```

**Host / emitter notes**

Package 'sqlite-net-pcl' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "sqlite-net-pcl",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: TodoSQLite.csproj
MAUI type: sqlite-net-pcl on <App>
Suggested message: #callSqlitenetpcl
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NuGet:SQLitePCLRaw.lib.e_sqlite3] (`TodoSQLite.csproj`)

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
Source: TodoSQLite.csproj
MAUI type: SQLitePCLRaw.lib.e_sqlite3 on <App>
Suggested message: #callESqlite3
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NuGet:SQLitePCLRaw.lib.e_sqlite3.android] (`TodoSQLite.csproj`)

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
Source: TodoSQLite.csproj
MAUI type: SQLitePCLRaw.lib.e_sqlite3.android on <App>
Suggested message: #callAndroid
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[TodoItemPage]** (`Views/TodoItemPage.xaml`): No matching ViewModel found for 'TodoItemPage'. Synthesizing MVU model keys from XAML bindings.
- **[TodoListPage]** (`Views/TodoListPage.xaml`): No matching ViewModel found for 'TodoListPage'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`Views/TodoItemPage.xaml:24`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/TodoListPage.xaml:18`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[CollectionView.ItemTemplate]** (`Views/TodoListPage.xaml:34`): Custom <CollectionView.ItemTemplate> simplified to TalkDSL ListView string rows. _Suggestion: For rich row layouts, map over the collection in view:dispatch: or extend ListView._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 19 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Data/TodoSQLite/TodoSQLite`): Loaded 53 resource value(s) and 67 style(s) for MAUI visual parity.
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Data/TodoSQLite/TodoSQLite-TalkDSL`): Verified TodoListPageApp parses cleanly and evaluates init + view:dispatch: (a VerticalStack(children: 3)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Data/TodoSQLite/TodoSQLite-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Data/TodoSQLite/TodoSQLite-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
