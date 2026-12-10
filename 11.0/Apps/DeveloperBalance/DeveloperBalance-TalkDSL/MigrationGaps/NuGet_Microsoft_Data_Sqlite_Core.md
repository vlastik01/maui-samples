# Migration gap — NuGet:Microsoft.Data.Sqlite.Core

- **Status:** Resolved — Live DeveloperBalanceApp in Shared/DeveloperBalance.st (in-memory seed, flyout, dashboard, projects, tasks, meta).

- **Category:** `NuGet`
- **Source:** `DeveloperBalance.csproj`
- **Message:** External NuGet package 'Microsoft.Data.Sqlite.Core' is not automatically migrated.
- **Summary:** Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL.

## Suggested Smalltalk

```smalltalk
"External package Microsoft.Data.Sqlite.Core — call via Cmd/Task after interop wiring."
#callCore -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'Microsoft.Data.Sqlite.Core not wired yet.'
].
```

## Host / emitter notes

Package 'Microsoft.Data.Sqlite.Core' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

## Interop / Platforms sketch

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

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (NuGet).
Source: DeveloperBalance.csproj
MAUI type: Microsoft.Data.Sqlite.Core on <App>
Suggested message: #callCore
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

