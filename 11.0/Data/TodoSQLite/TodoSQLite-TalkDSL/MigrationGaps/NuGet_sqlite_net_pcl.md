# Migration gap — NuGet:sqlite-net-pcl

- **Status:** Resolved — Live keeps the TodoItem table in memory. Insert, update, and delete use the same rules as TodoItemDatabase (new rows get the next id, id 0 is not deleted, a blank name is refused).
- **Category:** `NuGet`
- **Source:** `TodoSQLite.csproj`
- **Message:** External NuGet package 'sqlite-net-pcl' is not automatically migrated.
- **Summary:** Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL.

## Suggested Smalltalk

```smalltalk
"External package sqlite-net-pcl — call via Cmd/Task after interop wiring."
#callSqlitenetpcl -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'sqlite-net-pcl not wired yet.'
].
```

## Host / emitter notes

Package 'sqlite-net-pcl' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

## Interop / Platforms sketch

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

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (NuGet).
Source: TodoSQLite.csproj
MAUI type: sqlite-net-pcl on <App>
Suggested message: #callSqlitenetpcl
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

