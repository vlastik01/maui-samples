# TalkDSL MAUI Migration Report — VideoDemos

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/Handlers/CreateHandlerDemo/`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/Handlers/CreateHandlerDemo/CreateHandlerDemo-TalkDSL`
- **Entry MVU class:** `VideoDemosApp`
- **Project manifest:** `VideoDemosProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **8**
- State properties migrated: **40**
- Commands migrated: **0**
- Widgets mapped: **108**
- Diagnostics: **8** gap(s), **21** warning(s), **26** info
- Style catalog: **52** resource value(s), **60** style(s)
- Resources resolved: **30**, unresolved: **0**
- Interactions hoisted: **12**

## Styles & resources

- Resolved `DemoLayout`
- Resolved `DemoHeader`
- Resolved `Eyebrow`
- Resolved `Title1`
- Resolved `Lead`
- Resolved `LayoutSurface`
- Resolved `VideoPlaceholder`
- Resolved `Icon`
- Resolved `ElephantsDream`
- Resolved `TimeLabel`
- Resolved `CompactButton`
- Resolved `CompactTonalButton`
- Resolved `BigBuckBunny`
- Resolved `TransportButton`
- Resolved `TransportTonalButton`
- Resolved `HeroStart`
- Resolved `HeroMiddle`
- Resolved `HeroEnd`
- Resolved `Body`
- Resolved `SectionHeader`
- Resolved `DemoCardTemplate`
- Resolved `IconTile`
- Resolved `Headline`
- Resolved `Caption`
- Resolved `Hint`
- Resolved `HintLabel`
- Resolved `VideoListItem`
- Resolved `VideoListItemIcon`
- Resolved `Teal`
- Resolved `Card`

## Behaviors / Effects / VSM / Triggers (hoisted to ViewModel)

- **[Trigger]** `DataTrigger` on `<Border>` → #sourceTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/Handlers/CreateHandlerDemo/VideoDemos/Views/BindToVideoPlayerPage.xaml:28`): DataTrigger on Source=={x:Null} → #sourceTrigger / view match.
- **[Trigger]** `DataTrigger` on `<ActivityIndicator>` → #statusTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/Handlers/CreateHandlerDemo/VideoDemos/Views/CustomPositionBarPage.xaml:43`): DataTrigger on Status=={x:Static controls:VideoStatus.NotReady} → #statusTrigger / view match.
- **[Trigger]** `DataTrigger` on `<Button>` → #statusTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/Handlers/CreateHandlerDemo/VideoDemos/Views/CustomPositionBarPage.xaml:69`): DataTrigger on Status=={x:Static controls:VideoStatus.Playing} → #statusTrigger / view match.
- **[Trigger]** `DataTrigger` on `<Button>` → #statusTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/Handlers/CreateHandlerDemo/VideoDemos/Views/CustomPositionBarPage.xaml:75`): DataTrigger on Status=={x:Static controls:VideoStatus.NotReady} → #statusTrigger / view match.
- **[Trigger]** `DataTrigger` on `<Button>` → #statusTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/Handlers/CreateHandlerDemo/VideoDemos/Views/CustomPositionBarPage.xaml:88`): DataTrigger on Status=={x:Static controls:VideoStatus.NotReady} → #statusTrigger / view match.
- **[Trigger]** `DataTrigger` on `<PositionSlider>` → #statusTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/Handlers/CreateHandlerDemo/VideoDemos/Views/CustomPositionBarPage.xaml:109`): DataTrigger on Status=={x:Static controls:VideoStatus.NotReady} → #statusTrigger / view match.
- **[Trigger]** `DataTrigger` on `<ActivityIndicator>` → #statusTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/Handlers/CreateHandlerDemo/VideoDemos/Views/CustomTransportPage.xaml:26`): DataTrigger on Status=={x:Static controls:VideoStatus.NotReady} → #statusTrigger / view match.
- **[Trigger]** `DataTrigger` on `<Button>` → #statusTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/Handlers/CreateHandlerDemo/VideoDemos/Views/CustomTransportPage.xaml:46`): DataTrigger on Status=={x:Static controls:VideoStatus.Playing} → #statusTrigger / view match.
- **[Trigger]** `DataTrigger` on `<Button>` → #statusTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/Handlers/CreateHandlerDemo/VideoDemos/Views/CustomTransportPage.xaml:52`): DataTrigger on Status=={x:Static controls:VideoStatus.NotReady} → #statusTrigger / view match.
- **[Trigger]** `DataTrigger` on `<Button>` → #statusTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/Handlers/CreateHandlerDemo/VideoDemos/Views/CustomTransportPage.xaml:65`): DataTrigger on Status=={x:Static controls:VideoStatus.NotReady} → #statusTrigger / view match.
- **[Trigger]** `DataTrigger` on `<Grid>` → #sourceTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/Handlers/CreateHandlerDemo/VideoDemos/Views/PlayLibraryVideoPage.xaml:27`): DataTrigger on Source=={x:Null} → #sourceTrigger / view match.
- **[Trigger]** `DataTrigger` on `<Border>` → #sourceTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/Handlers/CreateHandlerDemo/VideoDemos/Views/SelectWebVideoPage.xaml:25`): DataTrigger on Source=={x:Null} → #sourceTrigger / view match.

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/Handlers/CreateHandlerDemo/CreateHandlerDemo-TalkDSL/MigrationGaps`

### [Video] (`VideoDemos/Views/BindToVideoPlayerPage.xaml:19`)

MAUI control <Video> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Video"
"MAUI control <Video> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: VideoDemos/Views/BindToVideoPlayerPage.xaml:19
MAUI type: Video on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Video] (`VideoDemos/Views/CustomPositionBarPage.xaml:37`)

MAUI control <Video> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Video"
"MAUI control <Video> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: VideoDemos/Views/CustomPositionBarPage.xaml:37
MAUI type: Video on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [PositionSlider] (`VideoDemos/Views/CustomPositionBarPage.xaml:103`)

MAUI control <PositionSlider> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: PositionSlider"
"MAUI control <PositionSlider> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: VideoDemos/Views/CustomPositionBarPage.xaml:103
MAUI type: PositionSlider on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Video] (`VideoDemos/Views/CustomTransportPage.xaml:19`)

MAUI control <Video> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Video"
"MAUI control <Video> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: VideoDemos/Views/CustomTransportPage.xaml:19
MAUI type: Video on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Video] (`VideoDemos/Views/PlayLibraryVideoPage.xaml:19`)

MAUI control <Video> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Video"
"MAUI control <Video> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: VideoDemos/Views/PlayLibraryVideoPage.xaml:19
MAUI type: Video on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Video] (`VideoDemos/Views/PlayVideoResourcePage.xaml:17`)

MAUI control <Video> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Video"
"MAUI control <Video> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: VideoDemos/Views/PlayVideoResourcePage.xaml:17
MAUI type: Video on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Video] (`VideoDemos/Views/PlayWebVideoPage.xaml:17`)

MAUI control <Video> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Video"
"MAUI control <Video> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: VideoDemos/Views/PlayWebVideoPage.xaml:17
MAUI type: Video on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Video] (`VideoDemos/Views/SelectWebVideoPage.xaml:19`)

MAUI control <Video> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Video"
"MAUI control <Video> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: VideoDemos/Views/SelectWebVideoPage.xaml:19
MAUI type: Video on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[BindToVideoPlayerPage]** (`VideoDemos/Views/BindToVideoPlayerPage.xaml`): No matching ViewModel found for 'BindToVideoPlayerPage'. Synthesizing MVU model keys from XAML bindings.
- **[CustomPositionBarPage]** (`VideoDemos/Views/CustomPositionBarPage.xaml`): No matching ViewModel found for 'CustomPositionBarPage'. Synthesizing MVU model keys from XAML bindings.
- **[CustomTransportPage]** (`VideoDemos/Views/CustomTransportPage.xaml`): No matching ViewModel found for 'CustomTransportPage'. Synthesizing MVU model keys from XAML bindings.
- **[MainPage]** (`VideoDemos/Views/MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.
- **[PlayLibraryVideoPage]** (`VideoDemos/Views/PlayLibraryVideoPage.xaml`): No matching ViewModel found for 'PlayLibraryVideoPage'. Synthesizing MVU model keys from XAML bindings.
- **[PlayVideoResourcePage]** (`VideoDemos/Views/PlayVideoResourcePage.xaml`): No matching ViewModel found for 'PlayVideoResourcePage'. Synthesizing MVU model keys from XAML bindings.
- **[PlayWebVideoPage]** (`VideoDemos/Views/PlayWebVideoPage.xaml`): No matching ViewModel found for 'PlayWebVideoPage'. Synthesizing MVU model keys from XAML bindings.
- **[SelectWebVideoPage]** (`VideoDemos/Views/SelectWebVideoPage.xaml`): No matching ViewModel found for 'SelectWebVideoPage'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`VideoDemos/Views/BindToVideoPlayerPage.xaml:18`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`VideoDemos/Views/BindToVideoPlayerPage.xaml:70`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`VideoDemos/Views/CustomPositionBarPage.xaml:25`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`VideoDemos/Views/CustomPositionBarPage.xaml:35`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`VideoDemos/Views/CustomTransportPage.xaml:7`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`VideoDemos/Views/CustomTransportPage.xaml:17`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`VideoDemos/Views/PlayLibraryVideoPage.xaml:8`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`VideoDemos/Views/PlayLibraryVideoPage.xaml:18`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`VideoDemos/Views/PlayLibraryVideoPage.xaml:21`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`VideoDemos/Views/PlayVideoResourcePage.xaml:7`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`VideoDemos/Views/PlayWebVideoPage.xaml:7`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`VideoDemos/Views/SelectWebVideoPage.xaml:18`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`VideoDemos/Views/SelectWebVideoPage.xaml:64`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[ConfigureMauiHandlers]** (`VideoDemos/MauiProgram.cs`): Dropped MAUI handler registration 'VideoHandler'. The migrated module does not reference Microsoft.Maui or ConfigureMauiHandlers. _Suggestion: Flyout chrome is a static TalkDSL binding (SplitView / NavigationSplitView / ModalNavigationDrawer), not a MAUI handler._
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/Handlers/CreateHandlerDemo/`): Loaded 52 resource value(s) and 60 style(s) for MAUI visual parity.
- **[MauiInteractionHoister]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/Handlers/CreateHandlerDemo/`): Hoisted 12 Behavior/Effect/VSM/Trigger/gesture attachment(s) into ViewModel state/commands.
- **[Grid]** (`VideoDemos/Views/BindToVideoPlayerPage.xaml:8`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid.StackedCell]** (`VideoDemos/Views/BindToVideoPlayerPage.xaml:19`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Border.IsVisible]** (`VideoDemos/Views/BindToVideoPlayerPage.xaml:24`): IsVisible=False mapped to opacity: 0 (layout space may still be reserved).
- **[Grid.StackedCell]** (`VideoDemos/Views/CustomPositionBarPage.xaml:37`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[ActivityIndicator.IsVisible]** (`VideoDemos/Views/CustomPositionBarPage.xaml:40`): IsVisible=False mapped to opacity: 0 (layout space may still be reserved).
- **[ActivityIndicator]** (`VideoDemos/Views/CustomPositionBarPage.xaml:40`): MAUI <ActivityIndicator> → TalkDSL Spinner (ActivityIndicator subclass) isRunning:/foregroundColor:. _Suggestion: Keep busy state in update:model:; toggle via Switch #setIsRunning when IsRunning binds to a named Switch._
- **[Grid]** (`VideoDemos/Views/CustomPositionBarPage.xaml:54`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid.StackedCell]** (`VideoDemos/Views/CustomTransportPage.xaml:19`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[ActivityIndicator.IsVisible]** (`VideoDemos/Views/CustomTransportPage.xaml:23`): IsVisible=False mapped to opacity: 0 (layout space may still be reserved).
- **[ActivityIndicator]** (`VideoDemos/Views/CustomTransportPage.xaml:23`): MAUI <ActivityIndicator> → TalkDSL Spinner (ActivityIndicator subclass) isRunning:/foregroundColor:. _Suggestion: Keep busy state in update:model:; toggle via Switch #setIsRunning when IsRunning binds to a named Switch._
- **[Grid]** (`VideoDemos/Views/CustomTransportPage.xaml:37`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Ellipse.HeroDecor]** (`VideoDemos/Views/MainPage.xaml:67`): MAUI hero Ellipse decorations emit as Overlay behind the banner content. _Suggestion: Negative Margin keeps the circles clipped to the hero card._
- **[Ellipse]** (`VideoDemos/Views/MainPage.xaml:69`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Ellipse]** (`VideoDemos/Views/MainPage.xaml:75`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Grid]** (`VideoDemos/Views/MainPage.xaml:82`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[BindableLayout.Demos]** (`VideoDemos/Views/MainPage.xaml:122`): Emitted 5 DemoInfo gallery card(s). _Suggestion: Code-behind DemoInfo + NavigateCommand → TalkDSL #pushPage._
- **[BindableLayout.Demos]** (`VideoDemos/Views/MainPage.xaml:130`): Emitted 2 DemoInfo gallery card(s). _Suggestion: Code-behind DemoInfo + NavigateCommand → TalkDSL #pushPage._
- **[Grid.StackedCell]** (`VideoDemos/Views/PlayLibraryVideoPage.xaml:19`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid.IsVisible]** (`VideoDemos/Views/PlayLibraryVideoPage.xaml:21`): IsVisible=False mapped to opacity: 0 (layout space may still be reserved).
- **[Grid]** (`VideoDemos/Views/SelectWebVideoPage.xaml:8`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[Grid.StackedCell]** (`VideoDemos/Views/SelectWebVideoPage.xaml:19`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Border.IsVisible]** (`VideoDemos/Views/SelectWebVideoPage.xaml:21`): IsVisible=False mapped to opacity: 0 (layout space may still be reserved).
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/Handlers/CreateHandlerDemo/CreateHandlerDemo-TalkDSL`): Verified VideoDemosApp parses cleanly and evaluates init + view:dispatch: (a DockPanel(children: 2)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/Handlers/CreateHandlerDemo/CreateHandlerDemo-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/Handlers/CreateHandlerDemo/CreateHandlerDemo-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
