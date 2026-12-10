# Migration gap — NuGet:Ril.BlazorSignatureCanvas

- **Category:** `NuGet`
- **Source:** `PointOfSale.csproj`
- **Message:** External NuGet package 'Ril.BlazorSignatureCanvas' is not automatically migrated.
- **Summary:** Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL.

## Suggested Smalltalk

```smalltalk
"External package Ril.BlazorSignatureCanvas — call via Cmd/Task after interop wiring."
#callBlazorSignatureCanvas -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'Ril.BlazorSignatureCanvas not wired yet.'
].
```

## Host / emitter notes

Package 'Ril.BlazorSignatureCanvas' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

## Interop / Platforms sketch

```
{
  "nativeLibraries": [
    {
      "id": "Ril.BlazorSignatureCanvas",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (NuGet).
Source: PointOfSale.csproj
MAUI type: Ril.BlazorSignatureCanvas on <App>
Suggested message: #callBlazorSignatureCanvas
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

