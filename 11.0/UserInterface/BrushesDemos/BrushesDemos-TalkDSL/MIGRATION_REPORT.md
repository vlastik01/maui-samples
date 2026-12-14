# TalkDSL MAUI Migration Report — BrushesDemos

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/BrushesDemos/BrushesDemos`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/BrushesDemos/BrushesDemos-TalkDSL`
- **Entry MVU class:** `BrushesDemosApp`
- **Project manifest:** `BrushesDemosProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **7**
- State properties migrated: **18**
- Commands migrated: **0**
- Widgets mapped: **155**
- Diagnostics: **0** gap(s), **27** warning(s), **3** info
- Style catalog: **52** resource value(s), **50** style(s)
- Resources resolved: **17**, unresolved: **0**
- Interactions hoisted: **0**

## Styles & resources

- Resolved `DemoLayout`
- Resolved `DemoHeader`
- Resolved `Eyebrow`
- Resolved `Title1`
- Resolved `Lead`
- Resolved `ListSurface`
- Resolved `DemoStack`
- Resolved `Card`
- Resolved `Headline`
- Resolved `GradientSwatch`
- Resolved `CodeCaption`
- Resolved `Title2`
- Resolved `HeroStart`
- Resolved `HeroEnd`
- Resolved `Body`
- Resolved `Hint`
- Resolved `HintLabel`

## Migration Gaps (Manual Follow-up Required)

_None._

## Warnings (Simplified / Best-Effort Mappings)

- **[ContentView]** (`Controls/GradientColorPicker.xaml:2`): Skipping XAML root <ContentView>; migrates ContentPage / *Page roots (not Shell/ContentView).
- **[AllSolidColorBrushesDemoPage]** (`Views/AllSolidColorBrushesDemoPage.xaml`): No matching ViewModel found for 'AllSolidColorBrushesDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[CSSDemoPage]** (`Views/CSSDemoPage.xaml`): No matching ViewModel found for 'CSSDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[LinearGradientBrushDemoPage]** (`Views/LinearGradientBrushDemoPage.xaml`): No matching ViewModel found for 'LinearGradientBrushDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[MainPage]** (`Views/MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.
- **[RadialGradientBrushDemoPage]** (`Views/RadialGradientBrushDemoPage.xaml`): No matching ViewModel found for 'RadialGradientBrushDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[SolidColorBrushDemoPage]** (`Views/SolidColorBrushDemoPage.xaml`): No matching ViewModel found for 'SolidColorBrushDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[UpdateBrushDemoPage]** (`Views/UpdateBrushDemoPage.xaml`): No matching ViewModel found for 'UpdateBrushDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`Views/AllSolidColorBrushesDemoPage.xaml:7`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/AllSolidColorBrushesDemoPage.xaml:20`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/LinearGradientBrushDemoPage.xaml:15`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/LinearGradientBrushDemoPage.xaml:45`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/LinearGradientBrushDemoPage.xaml:75`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/LinearGradientBrushDemoPage.xaml:106`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/MainPage.xaml:14`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/MainPage.xaml:26`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/MainPage.xaml:53`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/RadialGradientBrushDemoPage.xaml:15`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/RadialGradientBrushDemoPage.xaml:46`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/RadialGradientBrushDemoPage.xaml:76`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/SolidColorBrushDemoPage.xaml:15`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/SolidColorBrushDemoPage.xaml:36`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/SolidColorBrushDemoPage.xaml:57`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/SolidColorBrushDemoPage.xaml:78`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/UpdateBrushDemoPage.xaml:20`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/UpdateBrushDemoPage.xaml:41`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/UpdateBrushDemoPage.xaml:62`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 19 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/BrushesDemos/BrushesDemos`): Loaded 52 resource value(s) and 50 style(s) for MAUI visual parity.
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/BrushesDemos/BrushesDemos-TalkDSL`): Verified BrushesDemosApp parses cleanly and evaluates init + view:dispatch: (a VerticalStack(children: 2)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/BrushesDemos/BrushesDemos-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/BrushesDemos/BrushesDemos-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
