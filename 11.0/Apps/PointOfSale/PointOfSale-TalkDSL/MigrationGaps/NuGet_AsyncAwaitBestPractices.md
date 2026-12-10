# Migration gap — NuGet:AsyncAwaitBestPractices

- **Category:** `NuGet`
- **Source:** `PointOfSale.csproj`
- **Message:** External NuGet package 'AsyncAwaitBestPractices' is not automatically migrated.
- **Summary:** Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL.

## Suggested Smalltalk

```smalltalk
"External package AsyncAwaitBestPractices — call via Cmd/Task after interop wiring."
#callAsyncAwaitBestPractices -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'AsyncAwaitBestPractices not wired yet.'
].
```

## Host / emitter notes

Package 'AsyncAwaitBestPractices' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

## Interop / Platforms sketch

```
{
  "nativeLibraries": [
    {
      "id": "AsyncAwaitBestPractices",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (NuGet).
Source: PointOfSale.csproj
MAUI type: AsyncAwaitBestPractices on <App>
Suggested message: #callAsyncAwaitBestPractices
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

