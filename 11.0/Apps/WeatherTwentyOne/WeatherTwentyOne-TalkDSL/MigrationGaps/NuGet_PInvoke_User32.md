# Migration gap — NuGet:PInvoke.User32

- **Category:** `NuGet`
- **Source:** `WeatherTwentyOne.csproj`
- **Message:** External NuGet package 'PInvoke.User32' is not automatically migrated.
- **Summary:** Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL.

## Suggested Smalltalk

```smalltalk
"External package PInvoke.User32 — call via Cmd/Task after interop wiring."
#callUser32 -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'PInvoke.User32 not wired yet.'
].
```

## Host / emitter notes

Package 'PInvoke.User32' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

## Interop / Platforms sketch

```
{
  "nativeLibraries": [
    {
      "id": "PInvoke.User32",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (NuGet).
Source: WeatherTwentyOne.csproj
MAUI type: PInvoke.User32 on <App>
Suggested message: #callUser32
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

