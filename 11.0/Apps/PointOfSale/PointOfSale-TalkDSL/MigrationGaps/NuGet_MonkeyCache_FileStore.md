# Migration gap — NuGet:MonkeyCache.FileStore

- **Category:** `NuGet`
- **Source:** `PointOfSale.csproj`
- **Message:** External NuGet package 'MonkeyCache.FileStore' is not automatically migrated.
- **Summary:** Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL.

## Suggested Smalltalk

```smalltalk
"External package MonkeyCache.FileStore — call via Cmd/Task after interop wiring."
#callFileStore -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'MonkeyCache.FileStore not wired yet.'
].
```

## Host / emitter notes

Package 'MonkeyCache.FileStore' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

## Interop / Platforms sketch

```
{
  "nativeLibraries": [
    {
      "id": "MonkeyCache.FileStore",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (NuGet).
Source: PointOfSale.csproj
MAUI type: MonkeyCache.FileStore on <App>
Suggested message: #callFileStore
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

