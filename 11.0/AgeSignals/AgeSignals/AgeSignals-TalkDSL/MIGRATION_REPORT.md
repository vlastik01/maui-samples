# TalkDSL MAUI Migration Report — AgeSignals

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/AgeSignals/AgeSignals/`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/AgeSignals/AgeSignals/AgeSignals-TalkDSL`
- **Entry MVU class:** `AgeSignalsApp`
- **Project manifest:** `AgeSignalsProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **1**
- State properties migrated: **3**
- Commands migrated: **1**
- Widgets mapped: **64**
- Diagnostics: **1** gap(s), **9** warning(s), **6** info
- Style catalog: **58** resource value(s), **55** style(s)
- Resources resolved: **22**, unresolved: **0**
- Interactions hoisted: **1**

## Styles & resources

- Resolved `DemoLayout`
- Resolved `DemoHeader`
- Resolved `Eyebrow`
- Resolved `Title1`
- Resolved `Lead`
- Resolved `DemoSurface`
- Resolved `Caption`
- Resolved `Headline`
- Resolved `BodySecondary`
- Resolved `Green`
- Resolved `SuccessTint`
- Resolved `Amber`
- Resolved `WarningTint`
- Resolved `Icon`
- Resolved `Title2`
- Resolved `Body`
- Resolved `RangeTile`
- Resolved `RangeValue`
- Resolved `SectionHeader`
- Resolved `Hint`
- Resolved `RequirementIcon`
- Resolved `HintLabel`

## Behaviors / Effects / VSM / Triggers (hoisted to ViewModel)

- **[VisualState]** `VisualStateManager` on `<Border>` → #setResultBorderState (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/AgeSignals/AgeSignals/MainPage.xaml:109`): VisualStateManager → model #resultBorderState with 3 state(s).

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/AgeSignals/AgeSignals/AgeSignals-TalkDSL/MigrationGaps`

### [NuGet:Xamarin.Google.Android.Play.Age.Signals] (`AgeSignals.csproj`)

External NuGet package 'Xamarin.Google.Android.Play.Age.Signals' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package Xamarin.Google.Android.Play.Age.Signals — call via Cmd/Task after interop wiring."
#callSignals -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'Xamarin.Google.Android.Play.Age.Signals not wired yet.'
].
```

**Host / emitter notes**

Package 'Xamarin.Google.Android.Play.Age.Signals' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "Xamarin.Google.Android.Play.Age.Signals",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: AgeSignals.csproj
MAUI type: Xamarin.Google.Android.Play.Age.Signals on <App>
Suggested message: #callSignals
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[OnCheckAgeClicked]** (`MainPage.xaml.cs`): Code-behind event handler 'OnCheckAgeClicked' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[MainPage]** (`MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`MainPage.xaml:39`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:56`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:83`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:194`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:227`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:241`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:267`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 13 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/AgeSignals/AgeSignals/`): Loaded 58 resource value(s) and 55 style(s) for MAUI visual parity.
- **[MauiInteractionHoister]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/AgeSignals/AgeSignals/`): Hoisted 1 Behavior/Effect/VSM/Trigger/gesture attachment(s) into ViewModel state/commands.
- **[Border.IsVisible]** (`MainPage.xaml:109`): IsVisible=False mapped to opacity: 0 (layout space may still be reserved).
- **[Border.IsVisible]** (`MainPage.xaml:177`): IsVisible=False mapped to opacity: 0 (layout space may still be reserved).
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/AgeSignals/AgeSignals/AgeSignals-TalkDSL`): Verified AgeSignalsApp parses cleanly and evaluates init + view:dispatch: (a ScrollView(children: 1)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/AgeSignals/AgeSignals/AgeSignals-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/AgeSignals/AgeSignals/AgeSignals-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
