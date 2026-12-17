# TalkDSL MAUI Migration Report — WorkingWithTriggers

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/TriggersDemos/`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/TriggersDemos/TriggersDemos-TalkDSL`
- **Entry MVU class:** `WorkingWithTriggersApp`
- **Project manifest:** `WorkingWithTriggersProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **12**
- State properties migrated: **39**
- Commands migrated: **4**
- Widgets mapped: **159**
- Diagnostics: **4** gap(s), **24** warning(s), **10** info
- Style catalog: **52** resource value(s), **59** style(s)
- Resources resolved: **27**, unresolved: **0**
- Interactions hoisted: **6**

## Styles & resources

- Resolved `DemoLayout`
- Resolved `DemoHeader`
- Resolved `Eyebrow`
- Resolved `Title1`
- Resolved `Lead`
- Resolved `LayoutSurface`
- Resolved `AdaptiveTag`
- Resolved `Hint`
- Resolved `HintLabel`
- Resolved `DemoGridStyle`
- Resolved `Card`
- Resolved `DemoSurface`
- Resolved `Headline`
- Resolved `White`
- Resolved `TextPrimaryLight`
- Resolved `HeroStart`
- Resolved `HeroMiddle`
- Resolved `HeroEnd`
- Resolved `Body`
- Resolved `SectionHeader`
- Resolved `DemoCardTemplate`
- Resolved `BodySecondary`
- Resolved `Caption`
- Resolved `Amber`
- Resolved `IconTile`
- Resolved `Violet`
- Resolved `Icon`

## Behaviors / Effects / VSM / Triggers (hoisted to ViewModel)

- **[Trigger]** `DataTrigger` on `<Button>` → #textLengthTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/TriggersDemos/WorkingWithTriggers/Views/DataTriggerXaml.xaml:25`): DataTrigger on Text.Length==0 → #textLengthTrigger / view match.
- **[Trigger]** `Trigger` on `<Entry>` → #trigger_Trigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/TriggersDemos/WorkingWithTriggers/Views/EnterExitActionXaml.xaml:62`): Trigger stubbed as #trigger_Trigger.
- **[Trigger]** `EventTrigger` on `<Entry>` → #onTextChanged (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/TriggersDemos/WorkingWithTriggers/Views/EventTriggerXaml.xaml:20`): EventTrigger TextChanged → #onTextChanged.
- **[Trigger]** `MultiTrigger` on `<Button>` → #trigger_MultiTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/TriggersDemos/WorkingWithTriggers/Views/MultiTriggerXaml.xaml:40`): MultiTrigger stubbed as #trigger_MultiTrigger.
- **[Trigger]** `MultiTrigger` on `<Button>` → #trigger_MultiTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/TriggersDemos/WorkingWithTriggers/Views/MultiTriggerXaml.xaml:80`): MultiTrigger stubbed as #trigger_MultiTrigger.
- **[Trigger]** `Trigger` on `<Entry>` → #trigger_Trigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/TriggersDemos/WorkingWithTriggers/Views/PropertyTriggerXaml.xaml:40`): Trigger stubbed as #trigger_Trigger.

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/TriggersDemos/TriggersDemos-TalkDSL/MigrationGaps`

### [Trigger] (`WorkingWithTriggers/Views/EnterExitActionXaml.xaml:62`)

Trigger on <Entry> was hoisted to stub #trigger_Trigger.
_Express the trigger condition as model state and style branches in view:dispatch:._

**Category:** `Behavior`

**Suggested Smalltalk**

```smalltalk
"Stub for MAUI Behavior Trigger on <Entry>."
"In view:dispatch: wire the control event, e.g.:"
"  onTap: [ dispatch value: #trigger_Trigger ];"
#trigger_Trigger -> [
    model at: #status putImmutable: 'TODO: implement Trigger'.
].
```

**Host / emitter notes**

Wire a widget event on <Entry> (onTap:/onChange:/onSubmit:) that dispatches #trigger_Trigger. Ensure LiveDesktop and emitters invoke the block.

**Agent prompt**

```
TalkDSL MAUI migration gap (Behavior).
Source: /Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/TriggersDemos/WorkingWithTriggers/Views/EnterExitActionXaml.xaml:62
MAUI type: Trigger on <Entry>
Suggested message: #trigger_Trigger
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [MultiTrigger] (`WorkingWithTriggers/Views/MultiTriggerXaml.xaml:40`)

MultiTrigger on <Button> was hoisted to stub #trigger_MultiTrigger.
_Express the trigger condition as model state and style branches in view:dispatch:._

**Category:** `Behavior`

**Suggested Smalltalk**

```smalltalk
"Stub for MAUI Behavior MultiTrigger on <Button>."
"In view:dispatch: wire the control event, e.g.:"
"  onTap: [ dispatch value: #trigger_MultiTrigger ];"
#trigger_MultiTrigger -> [
    model at: #status putImmutable: 'TODO: implement MultiTrigger'.
].
```

**Host / emitter notes**

Wire a widget event on <Button> (onTap:/onChange:/onSubmit:) that dispatches #trigger_MultiTrigger. Ensure LiveDesktop and emitters invoke the block.

**Agent prompt**

```
TalkDSL MAUI migration gap (Behavior).
Source: /Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/TriggersDemos/WorkingWithTriggers/Views/MultiTriggerXaml.xaml:40
MAUI type: MultiTrigger on <Button>
Suggested message: #trigger_MultiTrigger
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [MultiTrigger] (`WorkingWithTriggers/Views/MultiTriggerXaml.xaml:80`)

MultiTrigger on <Button> was hoisted to stub #trigger_MultiTrigger.
_Express the trigger condition as model state and style branches in view:dispatch:._

**Category:** `Behavior`

**Suggested Smalltalk**

```smalltalk
"Stub for MAUI Behavior MultiTrigger on <Button>."
"In view:dispatch: wire the control event, e.g.:"
"  onTap: [ dispatch value: #trigger_MultiTrigger ];"
#trigger_MultiTrigger -> [
    model at: #status putImmutable: 'TODO: implement MultiTrigger'.
].
```

**Host / emitter notes**

Wire a widget event on <Button> (onTap:/onChange:/onSubmit:) that dispatches #trigger_MultiTrigger. Ensure LiveDesktop and emitters invoke the block.

**Agent prompt**

```
TalkDSL MAUI migration gap (Behavior).
Source: /Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/TriggersDemos/WorkingWithTriggers/Views/MultiTriggerXaml.xaml:80
MAUI type: MultiTrigger on <Button>
Suggested message: #trigger_MultiTrigger
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Trigger] (`WorkingWithTriggers/Views/PropertyTriggerXaml.xaml:40`)

Trigger on <Entry> was hoisted to stub #trigger_Trigger.
_Express the trigger condition as model state and style branches in view:dispatch:._

**Category:** `Behavior`

**Suggested Smalltalk**

```smalltalk
"Stub for MAUI Behavior Trigger on <Entry>."
"In view:dispatch: wire the control event, e.g.:"
"  onTap: [ dispatch value: #trigger_Trigger ];"
#trigger_Trigger -> [
    model at: #status putImmutable: 'TODO: implement Trigger'.
].
```

**Host / emitter notes**

Wire a widget event on <Entry> (onTap:/onChange:/onSubmit:) that dispatches #trigger_Trigger. Ensure LiveDesktop and emitters invoke the block.

**Agent prompt**

```
TalkDSL MAUI migration gap (Behavior).
Source: /Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/TriggersDemos/WorkingWithTriggers/Views/PropertyTriggerXaml.xaml:40
MAUI type: Trigger on <Entry>
Suggested message: #trigger_Trigger
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[AdaptiveTriggerDemoPage]** (`WorkingWithTriggers/Views/AdaptiveTriggerDemoPage.xaml`): No matching ViewModel found for 'AdaptiveTriggerDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[CompareStateTriggerDemoPage]** (`WorkingWithTriggers/Views/CompareStateTriggerDemoPage.xaml`): No matching ViewModel found for 'CompareStateTriggerDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[DataTriggerXaml]** (`WorkingWithTriggers/Views/DataTriggerXaml.xaml`): No matching ViewModel found for 'DataTriggerXaml'. Synthesizing MVU model keys from XAML bindings.
- **[DeviceStateTriggerDemoPage]** (`WorkingWithTriggers/Views/DeviceStateTriggerDemoPage.xaml`): No matching ViewModel found for 'DeviceStateTriggerDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[EnterExitActionXaml]** (`WorkingWithTriggers/Views/EnterExitActionXaml.xaml`): No matching ViewModel found for 'EnterExitActionXaml'. Synthesizing MVU model keys from XAML bindings.
- **[EventTriggerXaml]** (`WorkingWithTriggers/Views/EventTriggerXaml.xaml`): No matching ViewModel found for 'EventTriggerXaml'. Synthesizing MVU model keys from XAML bindings.
- **[MainPage]** (`WorkingWithTriggers/Views/MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.
- **[MultiTriggerXaml]** (`WorkingWithTriggers/Views/MultiTriggerXaml.xaml`): No matching ViewModel found for 'MultiTriggerXaml'. Synthesizing MVU model keys from XAML bindings.
- **[OnClickEventTriggerXaml]** (`WorkingWithTriggers/Views/OnClickEventTriggerXaml.xaml`): No matching ViewModel found for 'OnClickEventTriggerXaml'. Synthesizing MVU model keys from XAML bindings.
- **[OrientationStateTriggerDemoPage]** (`WorkingWithTriggers/Views/OrientationStateTriggerDemoPage.xaml`): No matching ViewModel found for 'OrientationStateTriggerDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[PropertyTriggerXaml]** (`WorkingWithTriggers/Views/PropertyTriggerXaml.xaml`): No matching ViewModel found for 'PropertyTriggerXaml'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`WorkingWithTriggers/Views/AdaptiveTriggerDemoPage.xaml:41`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`WorkingWithTriggers/Views/CompareStateTriggerDemoPage.xaml:40`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`WorkingWithTriggers/Views/CompareStateTriggerDemoPage.xaml:50`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`WorkingWithTriggers/Views/DataTriggerXaml.xaml:7`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`WorkingWithTriggers/Views/DeviceStateTriggerDemoPage.xaml:12`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`WorkingWithTriggers/Views/EnterExitActionXaml.xaml:46`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`WorkingWithTriggers/Views/EventTriggerXaml.xaml:8`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`WorkingWithTriggers/Views/MultiTriggerXaml.xaml:14`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`WorkingWithTriggers/Views/OnClickEventTriggerXaml.xaml:25`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`WorkingWithTriggers/Views/OrientationStateTriggerDemoPage.xaml:12`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`WorkingWithTriggers/Views/PropertyTriggerXaml.xaml:27`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`WorkingWithTriggers/Views/StateTriggerDemoPage.xaml:46`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`WorkingWithTriggers/Views/StateTriggerDemoPage.xaml:56`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[StateTriggerDemoPage]** (`WorkingWithTriggers/Views/StateTriggerDemoPage.xaml`): Paired ContentPage 'StateTriggerDemoPage' with ViewModel 'TriggerViewModel' (1 state properties, 0 commands).
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/TriggersDemos/`): Loaded 52 resource value(s) and 59 style(s) for MAUI visual parity.
- **[MauiInteractionHoister]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/TriggersDemos/`): Hoisted 6 Behavior/Effect/VSM/Trigger/gesture attachment(s) into ViewModel state/commands.
- **[Ellipse.HeroDecor]** (`WorkingWithTriggers/Views/MainPage.xaml:65`): MAUI hero Ellipse decorations emit as Overlay behind the banner content. _Suggestion: Negative Margin keeps the circles clipped to the hero card._
- **[Ellipse]** (`WorkingWithTriggers/Views/MainPage.xaml:67`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Ellipse]** (`WorkingWithTriggers/Views/MainPage.xaml:73`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Grid]** (`WorkingWithTriggers/Views/MainPage.xaml:80`): MAUI <Grid> with spans/fixed tracks emitted as first-class Grid (columnWidths:/rowHeights:). _Suggestion: Live BuildStarGrid + desktop emitter honor auto/star/pixel tracks and rowSpan/columnSpan._
- **[BindableLayout.Demos]** (`WorkingWithTriggers/Views/MainPage.xaml:120`): Emitted 6 DemoInfo gallery card(s). _Suggestion: Code-behind DemoInfo + NavigateCommand → TalkDSL #pushPage._
- **[BindableLayout.Demos]** (`WorkingWithTriggers/Views/MainPage.xaml:128`): Emitted 5 DemoInfo gallery card(s). _Suggestion: Code-behind DemoInfo + NavigateCommand → TalkDSL #pushPage._
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/TriggersDemos/TriggersDemos-TalkDSL`): Verified WorkingWithTriggersApp parses cleanly and evaluates init + view:dispatch: (a DockPanel(children: 2)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/TriggersDemos/TriggersDemos-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/TriggersDemos/TriggersDemos-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
