# TalkDSL MAUI Migration Report — Calculator

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/Calculator/src/Calculator`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/Calculator/Calculator-TalkDSL`
- **Entry MVU class:** `CalculatorApp`
- **Project manifest:** `CalculatorProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **1**
- State properties migrated: **2**
- Commands migrated: **0**
- Widgets mapped: **22**
- Diagnostics: **0** gap(s), **2** warning(s), **3** info
- Style catalog: **25** resource value(s), **27** style(s)
- Resources resolved: **2**, unresolved: **0**
- Interactions hoisted: **0**

## Styles & resources

- Resolved `Light`
- Resolved `LightGray`

## Migration Gaps (Manual Follow-up Required)

_None._

## Warnings (Simplified / Best-Effort Mappings)

- **[MainPage]** (`MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`MainPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 18 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/Calculator/src/Calculator`): Loaded 25 resource value(s) and 27 style(s) for MAUI visual parity.
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/Calculator/Calculator-TalkDSL`): Verified CalculatorApp parses cleanly and evaluates init + view:dispatch: (a VerticalStack(children: 6)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/Calculator/Calculator-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/Calculator/Calculator-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
