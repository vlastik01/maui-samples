# Migration gap — NuGet:Newtonsoft.Json

- **Category:** `NuGet`
- **Source:** `Weather.csproj`
- **Message:** External NuGet package 'Newtonsoft.Json' is not automatically migrated.
- **Summary:** Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL.

## Suggested Smalltalk

```smalltalk
"External package Newtonsoft.Json — call via Cmd/Task after interop wiring."
#callJson -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'Newtonsoft.Json not wired yet.'
].
```

## Host / emitter notes

Package 'Newtonsoft.Json' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

## Interop / Platforms sketch

```
{
  "nativeLibraries": [
    {
      "id": "Newtonsoft.Json",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (NuGet).
Source: Weather.csproj
MAUI type: Newtonsoft.Json on <App>
Suggested message: #callJson
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

