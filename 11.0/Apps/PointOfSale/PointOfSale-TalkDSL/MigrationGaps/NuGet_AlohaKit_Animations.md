# Migration gap — NuGet:AlohaKit.Animations

- **Category:** `NuGet`
- **Source:** `PointOfSale.csproj`
- **Message:** External NuGet package 'AlohaKit.Animations' is not automatically migrated.
- **Summary:** Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL.

## Suggested Smalltalk

```smalltalk
"External package AlohaKit.Animations — call via Cmd/Task after interop wiring."
#callAnimations -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'AlohaKit.Animations not wired yet.'
].
```

## Host / emitter notes

Package 'AlohaKit.Animations' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

## Interop / Platforms sketch

```
{
  "nativeLibraries": [
    {
      "id": "AlohaKit.Animations",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (NuGet).
Source: PointOfSale.csproj
MAUI type: AlohaKit.Animations on <App>
Suggested message: #callAnimations
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

