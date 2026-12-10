# Migration gap — NuGet:Plugin.Maui.KeyListener

- **Category:** `NuGet`
- **Source:** `PointOfSale.csproj`
- **Message:** External NuGet package 'Plugin.Maui.KeyListener' is not automatically migrated.
- **Summary:** Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL.

## Suggested Smalltalk

```smalltalk
"External package Plugin.Maui.KeyListener — call via Cmd/Task after interop wiring."
#callKeyListener -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'Plugin.Maui.KeyListener not wired yet.'
].
```

## Host / emitter notes

Package 'Plugin.Maui.KeyListener' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

## Interop / Platforms sketch

```
{
  "nativeLibraries": [
    {
      "id": "Plugin.Maui.KeyListener",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (NuGet).
Source: PointOfSale.csproj
MAUI type: Plugin.Maui.KeyListener on <App>
Suggested message: #callKeyListener
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

