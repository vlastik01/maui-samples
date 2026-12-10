# TalkDSL MAUI Migration Report — TipCalc

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/TipCalc/TipCalc/`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/TipCalc/TipCalc/TipCalc-TalkDSL`
- **Entry MVU class:** `TipCalcPageApp`
- **Project manifest:** `TipCalcProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **1**
- State properties migrated: **7**
- Commands migrated: **0**
- Widgets mapped: **32**
- Diagnostics: **0** gap(s), **2** warning(s), **5** info
- Style catalog: **18** resource value(s), **13** style(s)
- Resources resolved: **9**, unresolved: **1**
- Interactions hoisted: **0**

## Styles & resources

- Resolved `AppTitle`
- Resolved `Check`
- Resolved `CheckHeading`
- Resolved `Rule`
- Resolved `Field`
- Resolved `Amount`
- Resolved `TotalAmount`
- Resolved `Small`
- Resolved `TornEdge`
- **Unresolved** `Model`

## Migration Gaps (Manual Follow-up Required)

_None._

## Warnings (Simplified / Best-Effort Mappings)

- **[StaticResource:Model]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/TipCalc/TipCalc/`): Resource 'Model' was referenced but not found in App/Resources dictionaries.
- **[Grid]** (`TipCalcPage.xaml:37`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 21 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[TipCalcPage]** (`TipCalcPage.xaml`): Paired ContentPage 'TipCalcPage' with ViewModel 'TipCalcModel' (5 state properties, 0 commands).
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/TipCalc/TipCalc/`): Loaded 18 resource value(s) and 13 style(s) for MAUI visual parity.
- **[Path]** (`TipCalcPage.xaml:120`): MAUI <Path> → TalkDSL Path (SVG-ish data: + stroke:). _Suggestion: Host StreamGeometry.Parse; Stretch Uniform._
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/TipCalc/TipCalc/TipCalc-TalkDSL`): Verified TipCalcPageApp parses cleanly and evaluates init + view:dispatch: (a ScrollView(children: 1)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/TipCalc/TipCalc/TipCalc-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/TipCalc/TipCalc/TipCalc-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
