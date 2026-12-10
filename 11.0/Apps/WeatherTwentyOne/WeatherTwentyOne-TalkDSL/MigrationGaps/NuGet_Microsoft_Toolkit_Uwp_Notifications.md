# Migration gap — NuGet:Microsoft.Toolkit.Uwp.Notifications

- **Category:** `NuGet`
- **Source:** `WeatherTwentyOne.csproj`
- **Message:** External NuGet package 'Microsoft.Toolkit.Uwp.Notifications' is not automatically migrated.
- **Summary:** Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL.

## Suggested Smalltalk

```smalltalk
"External package Microsoft.Toolkit.Uwp.Notifications — call via Cmd/Task after interop wiring."
#callNotifications -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'Microsoft.Toolkit.Uwp.Notifications not wired yet.'
].
```

## Host / emitter notes

Package 'Microsoft.Toolkit.Uwp.Notifications' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

## Interop / Platforms sketch

```
{
  "nativeLibraries": [
    {
      "id": "Microsoft.Toolkit.Uwp.Notifications",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (NuGet).
Source: WeatherTwentyOne.csproj
MAUI type: Microsoft.Toolkit.Uwp.Notifications on <App>
Suggested message: #callNotifications
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

