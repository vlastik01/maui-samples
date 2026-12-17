# TalkDSL MAUI Migration Report — ControlTemplateDemos

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/ControlTemplateDemos/ControlTemplateDemos`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/ControlTemplateDemos/ControlTemplateDemos-TalkDSL`
- **Entry MVU class:** `ControlTemplateDemosApp`
- **Project manifest:** `ControlTemplateDemosProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **8**
- State properties migrated: **21**
- Commands migrated: **3**
- Widgets mapped: **177**
- Diagnostics: **0** gap(s), **20** warning(s), **31** info
- Style catalog: **52** resource value(s), **53** style(s)
- Resources resolved: **25**, unresolved: **0**
- Interactions hoisted: **2**

## Styles & resources

- Resolved `DemoLayout`
- Resolved `DemoHeader`
- Resolved `Eyebrow`
- Resolved `Title1`
- Resolved `Lead`
- Resolved `DemoSurface`
- Resolved `PersonTemplate`
- Resolved `Sky`
- Resolved `Pink`
- Resolved `Violet`
- Resolved `HeroStart`
- Resolved `HeroMiddle`
- Resolved `HeroEnd`
- Resolved `Body`
- Resolved `SectionHeader`
- Resolved `DemoCardTemplate`
- Resolved `CardViewControlTemplate`
- Resolved `CardViewCompressed`
- Resolved `BodySecondary`
- Resolved `TonalButton`
- Resolved `Card`
- Resolved `IconTile`
- Resolved `Icon`
- Resolved `Headline`
- Resolved `Caption`

## Behaviors / Effects / VSM / Triggers (hoisted to ViewModel)

- **[Gesture]** `TapGestureRecognizer` on `<Label>` → #tapped (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/ControlTemplateDemos/ControlTemplateDemos/Views/AccessTemplateElementPage.xaml:65`): TapGestureRecognizer → #tapped.
- **[Gesture]** `TapGestureRecognizer` on `<Label>` → #tapped (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/ControlTemplateDemos/ControlTemplateDemos/Views/ContentPresenterPage.xaml:65`): TapGestureRecognizer → #tapped.

## Migration Gaps (Manual Follow-up Required)

_None._

## Warnings (Simplified / Best-Effort Mappings)

- **[ContentView]** (`Controls/CardViewUI.xaml:2`): Skipping XAML root <ContentView>; migrates ContentPage / *Page roots (not Shell/ContentView).
- **[HeaderFooterPage]** (`Controls/HeaderFooterPage.xaml:2`): Page has no visual content child; emitting an empty VerticalStack.
- **[AccessTemplateElementPage]** (`Views/AccessTemplateElementPage.xaml`): No matching ViewModel found for 'AccessTemplateElementPage'. Synthesizing MVU model keys from XAML bindings.
- **[ContentPresenterPage]** (`Views/ContentPresenterPage.xaml`): No matching ViewModel found for 'ContentPresenterPage'. Synthesizing MVU model keys from XAML bindings.
- **[ControlTemplateStylePage]** (`Views/ControlTemplateStylePage.xaml`): No matching ViewModel found for 'ControlTemplateStylePage'. Synthesizing MVU model keys from XAML bindings.
- **[MainPage]** (`Views/MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.
- **[RelativeSourceBindingCardViewPage]** (`Views/RelativeSourceBindingCardViewPage.xaml`): No matching ViewModel found for 'RelativeSourceBindingCardViewPage'. Synthesizing MVU model keys from XAML bindings.
- **[ReplaceTemplateCardViewPage]** (`Views/ReplaceTemplateCardViewPage.xaml`): No matching ViewModel found for 'ReplaceTemplateCardViewPage'. Synthesizing MVU model keys from XAML bindings.
- **[TemplateBindingCardViewPage]** (`Views/TemplateBindingCardViewPage.xaml`): No matching ViewModel found for 'TemplateBindingCardViewPage'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`Views/AccessTemplateElementPage.xaml:38`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/AccessTemplateElementPage.xaml:11`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/AccessTemplateElementPage.xaml:51`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/BindToViewModelPage.xaml:68`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/ContentPresenterPage.xaml:38`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/ContentPresenterPage.xaml:10`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/ContentPresenterPage.xaml:51`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/ControlTemplateStylePage.xaml:69`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/RelativeSourceBindingCardViewPage.xaml:68`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/ReplaceTemplateCardViewPage.xaml:35`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/TemplateBindingCardViewPage.xaml:66`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 19 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[BindToViewModelPage]** (`Views/BindToViewModelPage.xaml`): Paired ContentPage 'BindToViewModelPage' with ViewModel 'PeopleViewModel' (1 state properties, 1 commands).
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/ControlTemplateDemos/ControlTemplateDemos`): Loaded 52 resource value(s) and 53 style(s) for MAUI visual parity.
- **[MauiInteractionHoister]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/ControlTemplateDemos/ControlTemplateDemos`): Hoisted 2 Behavior/Effect/VSM/Trigger/gesture attachment(s) into ViewModel state/commands.
- **[Grid.StackedCell]** (`Views/AccessTemplateElementPage.xaml:40`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid.StackedCell]** (`Views/AccessTemplateElementPage.xaml:48`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid.StackedCell]** (`Views/AccessTemplateElementPage.xaml:53`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid]** (`Views/BindToViewModelPage.xaml:30`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid.StackedCell]** (`Views/BindToViewModelPage.xaml:33`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid.StackedCell]** (`Views/ContentPresenterPage.xaml:40`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid.StackedCell]** (`Views/ContentPresenterPage.xaml:48`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid.StackedCell]** (`Views/ContentPresenterPage.xaml:53`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid]** (`Views/ControlTemplateStylePage.xaml:23`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/ControlTemplateStylePage.xaml:23`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/ControlTemplateStylePage.xaml:23`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Ellipse.HeroDecor]** (`Views/MainPage.xaml:66`): MAUI hero Ellipse decorations emit as Overlay behind the banner content. _Suggestion: Negative Margin keeps the circles clipped to the hero card._
- **[Ellipse]** (`Views/MainPage.xaml:68`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Ellipse]** (`Views/MainPage.xaml:74`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Grid]** (`Views/MainPage.xaml:81`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[BindableLayout.Demos]** (`Views/MainPage.xaml:121`): Emitted 5 DemoInfo gallery card(s). _Suggestion: Code-behind DemoInfo + NavigateCommand → TalkDSL #pushPage._
- **[BindableLayout.Demos]** (`Views/MainPage.xaml:129`): Emitted 2 DemoInfo gallery card(s). _Suggestion: Code-behind DemoInfo + NavigateCommand → TalkDSL #pushPage._
- **[Grid]** (`Views/RelativeSourceBindingCardViewPage.xaml:28`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/RelativeSourceBindingCardViewPage.xaml:28`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/RelativeSourceBindingCardViewPage.xaml:28`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/ReplaceTemplateCardViewPage.xaml:10`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/ReplaceTemplateCardViewPage.xaml:10`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/ReplaceTemplateCardViewPage.xaml:10`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/TemplateBindingCardViewPage.xaml:26`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/TemplateBindingCardViewPage.xaml:26`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/TemplateBindingCardViewPage.xaml:26`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/ControlTemplateDemos/ControlTemplateDemos-TalkDSL`): Verified ControlTemplateDemosApp parses cleanly and evaluates init + view:dispatch: (a DockPanel(children: 2)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/ControlTemplateDemos/ControlTemplateDemos-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/ControlTemplateDemos/ControlTemplateDemos-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
