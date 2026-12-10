# Migration gap — NuGet:SQLitePCLRaw.lib.e_sqlite3.android

- **Status:** Resolved — this Android native library is unused on Live. The same in-memory TodoItem list covers the database calls.
- **Category:** `NuGet`
- **Source:** `TodoSQLite.csproj`
- **Message:** External NuGet package 'SQLitePCLRaw.lib.e_sqlite3.android' is not automatically migrated.
- **Summary:** Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL.

## Suggested Smalltalk

```smalltalk
"External package SQLitePCLRaw.lib.e_sqlite3.android — call via Cmd/Task after interop wiring."
#callAndroid -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'SQLitePCLRaw.lib.e_sqlite3.android not wired yet.'
].
```

## Host / emitter notes

Package 'SQLitePCLRaw.lib.e_sqlite3.android' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

## Interop / Platforms sketch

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

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (NuGet).
Source: TodoSQLite.csproj
MAUI type: SQLitePCLRaw.lib.e_sqlite3.android on <App>
Suggested message: #callAndroid
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

