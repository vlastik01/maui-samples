# TalkDSL MAUI Migration Report — PassingData

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/PassingData/PassingData`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/PassingData/PassingData-TalkDSL`
- **Entry MVU class:** `PassingDataApp`
- **Project manifest:** `PassingDataProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **2**
- State properties migrated: **9**
- Commands migrated: **0**
- Widgets mapped: **50**
- Diagnostics: **0** gap(s), **8** warning(s), **3** info
- Style catalog: **53** resource value(s), **58** style(s)
- Resources resolved: **20**, unresolved: **0**
- Interactions hoisted: **0**

## Styles & resources

- Resolved `DemoLayout`
- Resolved `DemoHeader`
- Resolved `Eyebrow`
- Resolved `Title1`
- Resolved `Lead`
- Resolved `DemoSurface`
- Resolved `IconTile`
- Resolved `Icon`
- Resolved `Headline`
- Resolved `CodeChip`
- Resolved `CodeLabel`
- Resolved `Divider`
- Resolved `Caption`
- Resolved `Avatar`
- Resolved `AvatarBrush`
- Resolved `HeroStart`
- Resolved `AvatarLabel`
- Resolved `Title2`
- Resolved `BodySecondary`
- Resolved `TonalButton`

## Migration Gaps (Manual Follow-up Required)

_None._

## Warnings (Simplified / Best-Effort Mappings)

- **[MainPage]** (`MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.
- **[SecondPage]** (`SecondPage.xaml`): No matching ViewModel found for 'SecondPage'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`MainPage.xaml:8`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:19`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`SecondPage.xaml:9`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`SecondPage.xaml:20`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`SecondPage.xaml:43`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`SecondPage.xaml:56`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 21 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/PassingData/PassingData`): Loaded 53 resource value(s) and 58 style(s) for MAUI visual parity.
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/PassingData/PassingData-TalkDSL`): Verified PassingDataApp parses cleanly and evaluates init + view:dispatch: (a ScrollView(children: 1)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/PassingData/PassingData-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/PassingData/PassingData-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
