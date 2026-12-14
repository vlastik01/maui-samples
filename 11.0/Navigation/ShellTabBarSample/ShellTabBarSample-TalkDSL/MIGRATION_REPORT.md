# TalkDSL MAUI Migration Report — ShellTabBarSample

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/ShellTabBarSample/ShellTabBarSample`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/ShellTabBarSample/ShellTabBarSample-TalkDSL`
- **Entry MVU class:** `ShellTabBarSampleApp`
- **Project manifest:** `ShellTabBarSampleProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **1**
- State properties migrated: **2**
- Commands migrated: **0**
- Widgets mapped: **42**
- Diagnostics: **0** gap(s), **9** warning(s), **4** info
- Style catalog: **52** resource value(s), **55** style(s)
- Resources resolved: **15**, unresolved: **0**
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
- Resolved `Caption`
- Resolved `SectionHeader`
- Resolved `HierarchyIcon`
- Resolved `HierarchyType`
- Resolved `Card`
- Resolved `BodySecondary`

## Migration Gaps (Manual Follow-up Required)

_None._

## Warnings (Simplified / Best-Effort Mappings)

- **[OnCounterClicked]** (`MainPage.xaml.cs`): Code-behind event handler 'OnCounterClicked' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[MainPage]** (`MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`MainPage.xaml:19`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:36`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:65`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:76`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:89`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:107`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:125`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 19 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[AppShell]** (`AppShell.xaml`): AppShell defines 4 ShellContent routes; multi-page Shell navigation is not automatically wired in MVP. _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/ShellTabBarSample/ShellTabBarSample`): Loaded 52 resource value(s) and 55 style(s) for MAUI visual parity.
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/ShellTabBarSample/ShellTabBarSample-TalkDSL`): Verified ShellTabBarSampleApp parses cleanly and evaluates init + view:dispatch: (a ScrollView(children: 1)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/ShellTabBarSample/ShellTabBarSample-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/ShellTabBarSample/ShellTabBarSample-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
