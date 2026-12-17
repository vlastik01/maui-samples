# TalkDSL MAUI Migration Report — DataBindingDemos

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataBindingDemos/DataBindingDemos`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataBindingDemos/DataBindingDemos-TalkDSL`
- **Entry MVU class:** `DataBindingDemosApp`
- **Project manifest:** `DataBindingDemosProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **29**
- State properties migrated: **201**
- Commands migrated: **32**
- Widgets mapped: **489**
- Diagnostics: **0** gap(s), **60** warning(s), **44** info
- Style catalog: **61** resource value(s), **51** style(s)
- Resources resolved: **45**, unresolved: **0**
- Interactions hoisted: **9**

## Styles & resources

- Resolved `DemoLayout`
- Resolved `DemoHeader`
- Resolved `Eyebrow`
- Resolved `Title1`
- Resolved `Lead`
- Resolved `DemoSurface`
- Resolved `DemoText`
- Resolved `ColorPreview`
- Resolved `Title2`
- Resolved `Value`
- Resolved `Blue`
- Resolved `ListSurface`
- Resolved `HeroStart`
- Resolved `HeroMiddle`
- Resolved `HeroEnd`
- Resolved `Body`
- Resolved `ChipHeight`
- Resolved `BodySecondary`
- Resolved `Card`
- Resolved `SectionHeader`
- Resolved `Caption`
- Resolved `TonalButton`
- Resolved `Violet`
- Resolved `PersonIcon`
- Resolved `CardViewExpanderControlTemplate`
- Resolved `Teal`
- Resolved `FaceIcon`
- Resolved `Orange`
- Resolved `PetsIcon`
- Resolved `Rose`
- Resolved `CardViewControlTemplate`
- Resolved `White`
- Resolved `SelectableItem`
- Resolved `Headline`
- Resolved `IconTile`
- Resolved `Icon`
- Resolved `Chip`
- Resolved `ChipLabel`
- Resolved `fallbackImageUrl`
- Resolved `locationUnknown`
- Resolved `populationUnknown`
- Resolved `unknown`
- Resolved `YesText`
- Resolved `NoText`
- Resolved `Green`

## Behaviors / Effects / VSM / Triggers (hoisted to ViewModel)

- **[Trigger]** `IsEnabled` on `<Button>` → #textLength (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataBindingDemos/DataBindingDemos/Views/EnableButtonsPage.xaml:26`): IsEnabled binding → model #textLength.
- **[Trigger]** `IsEnabled` on `<Button>` → #textLength (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataBindingDemos/DataBindingDemos/Views/EnableButtonsPage.xaml:36`): IsEnabled binding → model #textLength.
- **[Trigger]** `IsEnabled` on `<Grid>` → #isEditing (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataBindingDemos/DataBindingDemos/Views/PersonEntryPage.xaml:31`): IsEnabled binding → model #isEditing.
- **[Trigger]** `DataTrigger` on `<Label>` → #trigger_DataTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataBindingDemos/DataBindingDemos/Views/RelativeSourceMultiBindingPage.xaml:50`): DataTrigger stubbed as #trigger_DataTrigger.
- **[Gesture]** `TapGestureRecognizer` on `<Grid>` → #tapped (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataBindingDemos/DataBindingDemos/Views/RelativeSourceMultiBindingPage.xaml:27`): TapGestureRecognizer → #tapped.
- **[Trigger]** `DataTrigger` on `<Label>` → #trigger_DataTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataBindingDemos/DataBindingDemos/Views/RelativeSourceMultiBindingPage.xaml:50`): DataTrigger stubbed as #trigger_DataTrigger.
- **[Gesture]** `TapGestureRecognizer` on `<Grid>` → #tapped (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataBindingDemos/DataBindingDemos/Views/RelativeSourceMultiBindingPage.xaml:27`): TapGestureRecognizer → #tapped.
- **[Trigger]** `DataTrigger` on `<Label>` → #trigger_DataTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataBindingDemos/DataBindingDemos/Views/RelativeSourceMultiBindingPage.xaml:50`): DataTrigger stubbed as #trigger_DataTrigger.
- **[Gesture]** `TapGestureRecognizer` on `<Grid>` → #tapped (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataBindingDemos/DataBindingDemos/Views/RelativeSourceMultiBindingPage.xaml:27`): TapGestureRecognizer → #tapped.

## Migration Gaps (Manual Follow-up Required)

_None._

## Warnings (Simplified / Best-Effort Mappings)

- **[AlternativeCodeBindingPage]** (`Views/AlternativeCodeBindingPage.xaml`): No matching ViewModel found for 'AlternativeCodeBindingPage'. Synthesizing MVU model keys from XAML bindings.
- **[AlternativeXamlBindingPage]** (`Views/AlternativeXamlBindingPage.xaml`): No matching ViewModel found for 'AlternativeXamlBindingPage'. Synthesizing MVU model keys from XAML bindings.
- **[BasicCodeBindingPage]** (`Views/BasicCodeBindingPage.xaml`): No matching ViewModel found for 'BasicCodeBindingPage'. Synthesizing MVU model keys from XAML bindings.
- **[BasicXamlBindingPage]** (`Views/BasicXamlBindingPage.xaml`): No matching ViewModel found for 'BasicXamlBindingPage'. Synthesizing MVU model keys from XAML bindings.
- **[BindingContextInheritancePage]** (`Views/BindingContextInheritancePage.xaml`): No matching ViewModel found for 'BindingContextInheritancePage'. Synthesizing MVU model keys from XAML bindings.
- **[CompiledColorListPage]** (`Views/CompiledColorListPage.xaml`): No matching ViewModel found for 'CompiledColorListPage'. Synthesizing MVU model keys from XAML bindings.
- **[EnableButtonsPage]** (`Views/EnableButtonsPage.xaml`): No matching ViewModel found for 'EnableButtonsPage'. Synthesizing MVU model keys from XAML bindings.
- **[MainPage]** (`Views/MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.
- **[MonkeyDetailsPage]** (`Views/MonkeyDetailsPage.xaml`): No matching ViewModel found for 'MonkeyDetailsPage'. Synthesizing MVU model keys from XAML bindings.
- **[PathVariationsPage]** (`Views/PathVariationsPage.xaml`): No matching ViewModel found for 'PathVariationsPage'. Synthesizing MVU model keys from XAML bindings.
- **[RelativeSourceSelfPage]** (`Views/RelativeSourceSelfPage.xaml`): No matching ViewModel found for 'RelativeSourceSelfPage'. Synthesizing MVU model keys from XAML bindings.
- **[RelativeSourceTemplatedParentPage]** (`Views/RelativeSourceTemplatedParentPage.xaml`): No matching ViewModel found for 'RelativeSourceTemplatedParentPage'. Synthesizing MVU model keys from XAML bindings.
- **[ReverseBindingPage]** (`Views/ReverseBindingPage.xaml`): No matching ViewModel found for 'ReverseBindingPage'. Synthesizing MVU model keys from XAML bindings.
- **[StringFormattingPage]** (`Views/StringFormattingPage.xaml`): No matching ViewModel found for 'StringFormattingPage'. Synthesizing MVU model keys from XAML bindings.
- **[SwitchIndicatorsPage]** (`Views/SwitchIndicatorsPage.xaml`): No matching ViewModel found for 'SwitchIndicatorsPage'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`Views/AlternativeCodeBindingPage.xaml:7`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/AlternativeXamlBindingPage.xaml:7`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/BasicCodeBindingPage.xaml:7`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/BasicXamlBindingPage.xaml:7`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/BetterColorSelectorPage.xaml:13`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/BindingContextInheritancePage.xaml:7`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/CompiledColorListPage.xaml:22`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/CompiledColorSelectorPage.xaml:13`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/DecimalKeypadPage.xaml:20`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/EnableButtonsPage.xaml:12`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/MainPage.xaml:15`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/MainPage.xaml:106`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/MainPage.xaml:45`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/MainPage.xaml:53`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/MixedBindingsPage.xaml:13`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/MonkeyDetailsPage.xaml:9`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/MonkeysPage.xaml:8`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/MultiBindingConverterPage.xaml:18`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/MultiBindingFallbackValuePage.xaml:17`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/MultiBindingStringFormatPage.xaml:13`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/MultiBindingStringFormatPage.xaml:23`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/NestedMultiBindingPage.xaml:19`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/PathVariationsPage.xaml:8`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/PersonEntryPage.xaml:13`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/PersonEntryPage.xaml:23`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/PersonEntryPage.xaml:31`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/PersonEntryPage.xaml:33`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/PersonEntryPage.xaml:68`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/RelativeSourceFindAncestorPage.xaml:9`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/RelativeSourceFindAncestorPage.xaml:26`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/RelativeSourceMultiBindingPage.xaml:87`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/RelativeSourceMultiBindingPage.xaml:41`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/RelativeSourceMultiBindingPage.xaml:59`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/RelativeSourceMultiBindingPage.xaml:41`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/RelativeSourceMultiBindingPage.xaml:59`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/RelativeSourceMultiBindingPage.xaml:41`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/RelativeSourceMultiBindingPage.xaml:59`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/RelativeSourceSelfPage.xaml:10`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/RelativeSourceTemplatedParentPage.xaml:62`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/ReverseBindingPage.xaml:7`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/RgbColorSelectorPage.xaml:16`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/SimpleColorSelectorPage.xaml:13`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/StringFormattingPage.xaml:8`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/SwitchIndicatorsPage.xaml:8`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/SwitchIndicatorsPage.xaml:18`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 19 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[BetterColorSelectorPage]** (`Views/BetterColorSelectorPage.xaml`): Paired ContentPage 'BetterColorSelectorPage' with ViewModel 'HslColorViewModel' (2 state properties, 0 commands).
- **[CompiledColorSelectorPage]** (`Views/CompiledColorSelectorPage.xaml`): Paired ContentPage 'CompiledColorSelectorPage' with ViewModel 'HslColorViewModel' (2 state properties, 0 commands).
- **[DecimalKeypadPage]** (`Views/DecimalKeypadPage.xaml`): Paired ContentPage 'DecimalKeypadPage' with ViewModel 'DecimalKeypadViewModel' (1 state properties, 3 commands).
- **[MixedBindingsPage]** (`Views/MixedBindingsPage.xaml`): Paired ContentPage 'MixedBindingsPage' with ViewModel 'HslColorViewModel' (2 state properties, 0 commands).
- **[MonkeysPage]** (`Views/MonkeysPage.xaml`): Paired ContentPage 'MonkeysPage' with ViewModel 'MonkeysViewModel' (1 state properties, 0 commands).
- **[MultiBindingConverterPage]** (`Views/MultiBindingConverterPage.xaml`): Paired ContentPage 'MultiBindingConverterPage' with ViewModel 'GroupViewModel' (5 state properties, 0 commands).
- **[MultiBindingFallbackValuePage]** (`Views/MultiBindingFallbackValuePage.xaml`): Paired ContentPage 'MultiBindingFallbackValuePage' with ViewModel 'GroupViewModel' (5 state properties, 0 commands).
- **[MultiBindingStringFormatPage]** (`Views/MultiBindingStringFormatPage.xaml`): Paired ContentPage 'MultiBindingStringFormatPage' with ViewModel 'GroupViewModel' (5 state properties, 0 commands).
- **[NestedMultiBindingPage]** (`Views/NestedMultiBindingPage.xaml`): Paired ContentPage 'NestedMultiBindingPage' with ViewModel 'GroupViewModel' (5 state properties, 0 commands).
- **[PersonEntryPage]** (`Views/PersonEntryPage.xaml`): Paired ContentPage 'PersonEntryPage' with ViewModel 'PersonCollectionViewModel' (3 state properties, 3 commands).
- **[RelativeSourceFindAncestorPage]** (`Views/RelativeSourceFindAncestorPage.xaml`): Paired ContentPage 'RelativeSourceFindAncestorPage' with ViewModel 'PeopleViewModel' (1 state properties, 1 commands).
- **[RelativeSourceMultiBindingPage]** (`Views/RelativeSourceMultiBindingPage.xaml`): Paired ContentPage 'RelativeSourceMultiBindingPage' with ViewModel 'GroupViewModel' (5 state properties, 0 commands).
- **[RgbColorSelectorPage]** (`Views/RgbColorSelectorPage.xaml`): Paired ContentPage 'RgbColorSelectorPage' with ViewModel 'RgbColorViewModel' (2 state properties, 0 commands).
- **[SimpleColorSelectorPage]** (`Views/SimpleColorSelectorPage.xaml`): Paired ContentPage 'SimpleColorSelectorPage' with ViewModel 'HslColorViewModel' (2 state properties, 0 commands).
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataBindingDemos/DataBindingDemos`): Loaded 61 resource value(s) and 51 style(s) for MAUI visual parity.
- **[DataTrigger]** (`Views/RelativeSourceMultiBindingPage.xaml:50`): DataTrigger on <Label> was hoisted to stub #trigger_DataTrigger. _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[DataTrigger]** (`Views/RelativeSourceMultiBindingPage.xaml:50`): DataTrigger on <Label> was hoisted to stub #trigger_DataTrigger. _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[DataTrigger]** (`Views/RelativeSourceMultiBindingPage.xaml:50`): DataTrigger on <Label> was hoisted to stub #trigger_DataTrigger. _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[MauiInteractionHoister]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataBindingDemos/DataBindingDemos`): Hoisted 9 Behavior/Effect/VSM/Trigger/gesture attachment(s) into ViewModel state/commands.
- **[Grid]** (`Views/AlternativeCodeBindingPage.xaml:17`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/AlternativeXamlBindingPage.xaml:17`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/BasicCodeBindingPage.xaml:17`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/BasicXamlBindingPage.xaml:17`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/BindingContextInheritancePage.xaml:18`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/CompiledColorListPage.xaml:7`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/DecimalKeypadPage.xaml:30`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Ellipse.HeroDecor]** (`Views/MainPage.xaml:119`): MAUI hero Ellipse decorations emit as Overlay behind the banner content. _Suggestion: Negative Margin keeps the circles clipped to the hero card._
- **[Ellipse]** (`Views/MainPage.xaml:121`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Ellipse]** (`Views/MainPage.xaml:127`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Grid]** (`Views/MainPage.xaml:134`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/MonkeysPage.xaml:23`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/MultiBindingConverterPage.xaml:28`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/NestedMultiBindingPage.xaml:29`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/RelativeSourceMultiBindingPage.xaml:23`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid.StackedCell]** (`Views/RelativeSourceMultiBindingPage.xaml:36`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid]** (`Views/RelativeSourceMultiBindingPage.xaml:23`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid.StackedCell]** (`Views/RelativeSourceMultiBindingPage.xaml:36`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid]** (`Views/RelativeSourceMultiBindingPage.xaml:23`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid.StackedCell]** (`Views/RelativeSourceMultiBindingPage.xaml:36`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid]** (`Views/RelativeSourceTemplatedParentPage.xaml:31`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/RelativeSourceTemplatedParentPage.xaml:31`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid]** (`Views/RelativeSourceTemplatedParentPage.xaml:31`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataBindingDemos/DataBindingDemos-TalkDSL`): Verified DataBindingDemosApp parses cleanly and evaluates init + view:dispatch: (a DockPanel(children: 2)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataBindingDemos/DataBindingDemos-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/DataBindingDemos/DataBindingDemos-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
