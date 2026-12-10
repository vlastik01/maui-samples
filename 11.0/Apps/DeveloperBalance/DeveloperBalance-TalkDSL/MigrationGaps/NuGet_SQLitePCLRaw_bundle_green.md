# Migration gap — NuGet:SQLitePCLRaw.bundle_green

- **Status:** Resolved — Live DeveloperBalanceApp in Shared/DeveloperBalance.st (in-memory seed, flyout, dashboard, projects, tasks, meta).

- **Category:** `NuGet`
- **Source:** `DeveloperBalance.csproj`
- **Message:** External NuGet package 'SQLitePCLRaw.bundle_green' is not automatically migrated.
- **Summary:** Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL.

## Suggested Smalltalk

```smalltalk
"External package SQLitePCLRaw.bundle_green — call via Cmd/Task after interop wiring."
#callBundleGreen -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'SQLitePCLRaw.bundle_green not wired yet.'
].
```

## Host / emitter notes

Package 'SQLitePCLRaw.bundle_green' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

## Interop / Platforms sketch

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

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (NuGet).
Source: DeveloperBalance.csproj
MAUI type: SQLitePCLRaw.bundle_green on <App>
Suggested message: #callBundleGreen
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

