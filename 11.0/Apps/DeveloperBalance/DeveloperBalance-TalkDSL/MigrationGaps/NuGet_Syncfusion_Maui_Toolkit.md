# Migration gap — NuGet:Syncfusion.Maui.Toolkit

- **Status:** Resolved — Live DeveloperBalanceApp in Shared/DeveloperBalance.st (in-memory seed, flyout, dashboard, projects, tasks, meta).

- **Category:** `NuGet`
- **Source:** `DeveloperBalance.csproj`
- **Message:** External NuGet package 'Syncfusion.Maui.Toolkit' is not automatically migrated.
- **Summary:** Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL.

## Suggested Smalltalk

```smalltalk
"External package Syncfusion.Maui.Toolkit — call via Cmd/Task after interop wiring."
#callToolkit -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'Syncfusion.Maui.Toolkit not wired yet.'
].
```

## Host / emitter notes

Package 'Syncfusion.Maui.Toolkit' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

## Interop / Platforms sketch

```
{
  "nativeLibraries": [
    {
      "id": "Syncfusion.Maui.Toolkit",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (NuGet).
Source: DeveloperBalance.csproj
MAUI type: Syncfusion.Maui.Toolkit on <App>
Suggested message: #callToolkit
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

