# TalkDSL MAUI Migration Report — DataTemplates

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataTemplateDemos/DataTemplates`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataTemplateDemos/DataTemplates-TalkDSL`
- **Entry MVU class:** `DataTemplatesApp`
- **Project manifest:** `DataTemplatesProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **5**
- State properties migrated: **29**
- Commands migrated: **0**
- Widgets mapped: **68**
- Diagnostics: **0** gap(s), **10** warning(s), **12** info
- Style catalog: **53** resource value(s), **52** style(s)
- Resources resolved: **24**, unresolved: **0**
- Interactions hoisted: **0**

## Styles & resources

- Resolved `HeroStart`
- Resolved `HeroMiddle`
- Resolved `HeroEnd`
- Resolved `Title1`
- Resolved `Body`
- Resolved `SectionHeader`
- Resolved `DemoLayout`
- Resolved `DemoHeader`
- Resolved `Eyebrow`
- Resolved `Lead`
- Resolved `ListSurface`
- Resolved `personDataTemplateSelector`
- Resolved `Hint`
- Resolved `HintLabel`
- Resolved `Card`
- Resolved `IconTile`
- Resolved `Violet`
- Resolved `Icon`
- Resolved `Headline`
- Resolved `Caption`
- Resolved `BodySecondary`
- Resolved `Teal`
- Resolved `Green`
- Resolved `Rose`

## Migration Gaps (Manual Follow-up Required)

_None._

## Warnings (Simplified / Best-Effort Mappings)

- **[ContentView]** (`Views/PersonView.xaml:2`): Skipping XAML root <ContentView>; migrates ContentPage / *Page roots (not Shell/ContentView).
- **[MainPage]** (`Views/MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.
- **[WithDataTemplatePage]** (`Views/WithDataTemplatePage.xaml`): No matching ViewModel found for 'WithDataTemplatePage'. Synthesizing MVU model keys from XAML bindings.
- **[WithDataTemplatePageFromType]** (`Views/WithDataTemplatePageFromType.xaml`): No matching ViewModel found for 'WithDataTemplatePageFromType'. Synthesizing MVU model keys from XAML bindings.
- **[WithDataTemplateSelectorPage]** (`Views/WithDataTemplateSelectorPage.xaml`): No matching ViewModel found for 'WithDataTemplateSelectorPage'. Synthesizing MVU model keys from XAML bindings.
- **[WithoutDataTemplatePage]** (`Views/WithoutDataTemplatePage.xaml`): No matching ViewModel found for 'WithoutDataTemplatePage'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`Views/WithDataTemplatePage.xaml:7`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/WithDataTemplatePageFromType.xaml:7`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/WithDataTemplateSelectorPage.xaml:76`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/WithoutDataTemplatePage.xaml:7`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 19 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataTemplateDemos/DataTemplates`): Loaded 53 resource value(s) and 52 style(s) for MAUI visual parity.
- **[Ellipse.HeroDecor]** (`Views/MainPage.xaml:27`): MAUI hero Ellipse decorations emit as Overlay behind the banner content. _Suggestion: Negative Margin keeps the circles clipped to the hero card._
- **[Ellipse]** (`Views/MainPage.xaml:29`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Ellipse]** (`Views/MainPage.xaml:35`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Grid]** (`Views/MainPage.xaml:42`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[BindableLayout.Demos]** (`Views/MainPage.xaml:83`): Emitted 4 DemoInfo gallery card(s). _Suggestion: Code-behind DemoInfo + NavigateCommand → TalkDSL #pushPage._
- **[Grid]** (`Views/WithDataTemplatePage.xaml:42`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/WithDataTemplatePageFromType.xaml:7`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/WithDataTemplateSelectorPage.xaml:13`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/WithDataTemplateSelectorPage.xaml:43`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataTemplateDemos/DataTemplates-TalkDSL`): Verified DataTemplatesApp parses cleanly and evaluates init + view:dispatch: (a DockPanel(children: 2)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataTemplateDemos/DataTemplates-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataTemplateDemos/DataTemplates-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
