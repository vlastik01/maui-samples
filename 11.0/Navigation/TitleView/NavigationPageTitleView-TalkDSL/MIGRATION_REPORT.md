# TalkDSL MAUI Migration Report — NavigationPageTitleView

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TitleView/NavigationPageTitleView`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TitleView/NavigationPageTitleView-TalkDSL`
- **Entry MVU class:** `NavigationPageTitleViewApp`
- **Project manifest:** `NavigationPageTitleViewProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **6**
- State properties migrated: **9**
- Commands migrated: **1**
- Widgets mapped: **100**
- Diagnostics: **0** gap(s), **17** warning(s), **5** info
- Style catalog: **53** resource value(s), **57** style(s)
- Resources resolved: **18**, unresolved: **0**
- Interactions hoisted: **0**

## Styles & resources

- Resolved `DemoLayout`
- Resolved `DemoHeader`
- Resolved `Eyebrow`
- Resolved `Title1`
- Resolved `Lead`
- Resolved `DemoSurface`
- Resolved `SectionHeader`
- Resolved `CodeChip`
- Resolved `Code`
- Resolved `MonospaceFont`
- Resolved `Caption`
- Resolved `Hint`
- Resolved `HintLabel`
- Resolved `Card`
- Resolved `TonalIconTile`
- Resolved `TonalIcon`
- Resolved `Headline`
- Resolved `TonalButton`

## Migration Gaps (Manual Follow-up Required)

_None._

## Warnings (Simplified / Best-Effort Mappings)

- **[AndroidNavigationPage]** (`Views/AndroidNavigationPage.xaml:2`): Page has no visual content child; emitting an empty VerticalStack.
- **[iOSNavigationPage]** (`Views/iOSNavigationPage.xaml:2`): Page has no visual content child; emitting an empty VerticalStack.
- **[AndroidExtendedTitleViewPage]** (`Views/AndroidExtendedTitleViewPage.xaml`): No matching ViewModel found for 'AndroidExtendedTitleViewPage'. Synthesizing MVU model keys from XAML bindings.
- **[AndroidNavigationPage]** (`Views/AndroidNavigationPage.xaml`): No matching ViewModel found for 'AndroidNavigationPage'. Synthesizing MVU model keys from XAML bindings.
- **[iOSExtendedTitleViewPage]** (`Views/iOSExtendedTitleViewPage.xaml`): No matching ViewModel found for 'iOSExtendedTitleViewPage'. Synthesizing MVU model keys from XAML bindings.
- **[iOSNavigationPage]** (`Views/iOSNavigationPage.xaml`): No matching ViewModel found for 'iOSNavigationPage'. Synthesizing MVU model keys from XAML bindings.
- **[MainPage]** (`Views/MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.
- **[TitleViewPage]** (`Views/TitleViewPage.xaml`): No matching ViewModel found for 'TitleViewPage'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`Views/AndroidExtendedTitleViewPage.xaml:20`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/iOSExtendedTitleViewPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/iOSExtendedTitleViewPage.xaml:16`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/MainPage.xaml:9`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/MainPage.xaml:19`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/MainPage.xaml:39`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/MainPage.xaml:60`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/TitleViewPage.xaml:13`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/TitleViewPage.xaml:25`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 21 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[AndroidExtendedTitleViewPage]** (`Views/AndroidExtendedTitleViewPage.xaml:7`): Baked Shell.TitleView / *.TitleView into the page VerticalStack (no Shell chrome).
- **[TitleViewPage]** (`Views/TitleViewPage.xaml:8`): Baked Shell.TitleView / *.TitleView into the page VerticalStack (no Shell chrome).
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TitleView/NavigationPageTitleView`): Loaded 53 resource value(s) and 57 style(s) for MAUI visual parity.
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TitleView/NavigationPageTitleView-TalkDSL`): Verified NavigationPageTitleViewApp parses cleanly and evaluates init + view:dispatch: (a VerticalStack(children: 2)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TitleView/NavigationPageTitleView-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TitleView/NavigationPageTitleView-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
