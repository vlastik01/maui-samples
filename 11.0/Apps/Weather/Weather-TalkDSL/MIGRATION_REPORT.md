# TalkDSL MAUI Migration Report — Weather

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/Weather/Weather`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/Weather/Weather-TalkDSL`
- **Entry MVU class:** `WeatherApp`
- **Project manifest:** `WeatherProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **1**
- State properties migrated: **10**
- Commands migrated: **0**
- Widgets mapped: **39**
- Diagnostics: **1** gap(s), **7** warning(s), **4** info
- Style catalog: **18** resource value(s), **13** style(s)
- Resources resolved: **8**, unresolved: **0**
- Interactions hoisted: **0**

## Styles & resources

- Resolved `AppTitle`
- Resolved `SearchBox`
- Resolved `Conditions`
- Resolved `City`
- Resolved `Temperature`
- Resolved `Glass`
- Resolved `StatCaption`
- Resolved `StatValue`

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/Weather/Weather-TalkDSL/MigrationGaps`

### [NuGet:Newtonsoft.Json] (`Weather.csproj`)

External NuGet package 'Newtonsoft.Json' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package Newtonsoft.Json — call via Cmd/Task after interop wiring."
#callJson -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'Newtonsoft.Json not wired yet.'
].
```

**Host / emitter notes**

Package 'Newtonsoft.Json' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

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

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: Weather.csproj
MAUI type: Newtonsoft.Json on <App>
Suggested message: #callJson
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[MainPage]** (`MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`MainPage.xaml:15`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:26`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:64`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:67`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:84`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:102`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 21 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/Weather/Weather`): Loaded 18 resource value(s) and 13 style(s) for MAUI visual parity.
- **[VerticalStackLayout.IsVisible]** (`MainPage.xaml:49`): IsVisible=False mapped to opacity: 0 (layout space may still be reserved).
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/Weather/Weather-TalkDSL`): Verified WeatherApp parses cleanly and evaluates init + view:dispatch: (a VerticalStack(children: 2)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/Weather/Weather-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/Weather/Weather-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
