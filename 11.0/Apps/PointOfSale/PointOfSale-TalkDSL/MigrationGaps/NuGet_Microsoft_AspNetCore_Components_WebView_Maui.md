# Migration gap — NuGet:Microsoft.AspNetCore.Components.WebView.Maui

- **Category:** `NuGet`
- **Source:** `PointOfSale.csproj`
- **Message:** External NuGet package 'Microsoft.AspNetCore.Components.WebView.Maui' is not automatically migrated.
- **Summary:** Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL.

## Suggested Smalltalk

```smalltalk
"External package Microsoft.AspNetCore.Components.WebView.Maui — call via Cmd/Task after interop wiring."
#callMaui -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'Microsoft.AspNetCore.Components.WebView.Maui not wired yet.'
].
```

## Host / emitter notes

Package 'Microsoft.AspNetCore.Components.WebView.Maui' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

## Interop / Platforms sketch

```
{
  "nativeLibraries": [
    {
      "id": "Microsoft.AspNetCore.Components.WebView.Maui",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (NuGet).
Source: PointOfSale.csproj
MAUI type: Microsoft.AspNetCore.Components.WebView.Maui on <App>
Suggested message: #callMaui
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

