# TalkDSL MAUI Migration Report — LocalizationDemo

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/Localization/`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/Localization/Localization-TalkDSL`
- **Entry MVU class:** `LocalizationDemoApp`
- **Project manifest:** `LocalizationDemoProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **2**
- State properties migrated: **4**
- Commands migrated: **0**
- Widgets mapped: **33**
- Diagnostics: **0** gap(s), **5** warning(s), **2** info
- Style catalog: **52** resource value(s), **52** style(s)
- Resources resolved: **14**, unresolved: **0**
- Interactions hoisted: **0**

## Styles & resources

- Resolved `DemoLayout`
- Resolved `DemoHeader`
- Resolved `Icon`
- Resolved `Eyebrow`
- Resolved `Title1`
- Resolved `Lead`
- Resolved `DemoSurface`
- Resolved `Headline`
- Resolved `TonalButton`
- Resolved `Card`
- Resolved `IconTile`
- Resolved `Violet`
- Resolved `White`
- Resolved `Body`

## Migration Gaps (Manual Follow-up Required)

_None._

## Warnings (Simplified / Best-Effort Mappings)

- **[LocalizedPage]** (`LocalizationDemo/LocalizedPage.xaml`): No matching ViewModel found for 'LocalizedPage'. Synthesizing MVU model keys from XAML bindings.
- **[SettingsPage]** (`LocalizationDemo/SettingsPage.xaml`): No matching ViewModel found for 'SettingsPage'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`LocalizationDemo/LocalizedPage.xaml:11`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`LocalizationDemo/SettingsPage.xaml:10`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`LocalizationDemo/SettingsPage.xaml:24`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/Localization/`): Loaded 52 resource value(s) and 52 style(s) for MAUI visual parity.
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/Localization/Localization-TalkDSL`): Verified LocalizationDemoApp parses cleanly and evaluates init + view:dispatch: (a DockPanel(children: 2)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/Localization/Localization-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/Localization/Localization-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
