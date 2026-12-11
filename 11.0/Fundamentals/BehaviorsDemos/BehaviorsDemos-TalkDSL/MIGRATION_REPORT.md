# TalkDSL MAUI Migration Report — BehaviorsDemos

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/BehaviorsDemos/`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/BehaviorsDemos/BehaviorsDemos-TalkDSL`
- **Entry MVU class:** `BehaviorsDemosApp`
- **Project manifest:** `BehaviorsDemosProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **6**
- State properties migrated: **16**
- Commands migrated: **3**
- Widgets mapped: **63**
- Diagnostics: **3** gap(s), **17** warning(s), **5** info
- Style catalog: **52** resource value(s), **53** style(s)
- Resources resolved: **17**, unresolved: **2**
- Interactions hoisted: **3**

## Styles & resources

- Resolved `DemoLayout`
- Resolved `DemoHeader`
- Resolved `Eyebrow`
- Resolved `Title1`
- Resolved `Lead`
- Resolved `DemoSurface`
- Resolved `Caption`
- Resolved `ListSurface`
- Resolved `Headline`
- Resolved `HeroStart`
- Resolved `HeroEnd`
- Resolved `Body`
- Resolved `SectionHeader`
- Resolved `NumericValidationStyle`
- Resolved `Rose`
- Resolved `Hint`
- Resolved `HintLabel`
- **Unresolved** `SelectedItemConverter`
- **Unresolved** `DemoCardTemplate`

## Behaviors / Effects / VSM / Triggers (hoisted to ViewModel)

- **[Behavior]** `EventToCommandBehavior` on `<CollectionView>` → #outputAge (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/BehaviorsDemos/BehaviorsDemos/Views/XAML/EventToCommandBehaviorPage.xaml:36`): EventToCommand (SelectionChanged) → #outputAge via onSelect.
- **[Behavior]** `NumericValidationBehavior` on `<Entry>` → #behavior_NumericValidationBehavior (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/BehaviorsDemos/BehaviorsDemos/Views/XAML/NumericValidationPage.xaml:22`): Custom NumericValidationBehavior lowered to stub message #behavior_NumericValidationBehavior; native platform code needs .ios.st/.android.st or interop.
- **[Behavior]** `TintColorBehavior` on `<Image>` → #behavior_TintColorBehavior (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/BehaviorsDemos/BehaviorsDemos/Views/XAML/PlatformBehaviorPage.xaml:22`): Custom TintColorBehavior lowered to stub message #behavior_TintColorBehavior; native platform code needs .ios.st/.android.st or interop.

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/BehaviorsDemos/BehaviorsDemos-TalkDSL/MigrationGaps`

### [OutputAge] (`BehaviorsDemos/HomePageViewModel.cs:33`)

Unsupported C# statement: `SelectedItemText = string.Format("{0} is {1} years old.", person.Name, person.Age);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OutputAge"
"Unsupported C# statement: `SelectedItemText = string.Format("{0} is {1} years old.", person.Name, person.Age);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: BehaviorsDemos/HomePageViewModel.cs:33
MAUI type: OutputAge on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OutputAge] (`BehaviorsDemos/HomePageViewModel.cs:34`)

Unsupported C# statement: `OnPropertyChanged("SelectedItemText");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OutputAge"
"Unsupported C# statement: `OnPropertyChanged("SelectedItemText");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: BehaviorsDemos/HomePageViewModel.cs:34
MAUI type: OutputAge on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [TintColorBehavior] (`BehaviorsDemos/Views/XAML/PlatformBehaviorPage.xaml:22`)

Custom Behavior 'TintColorBehavior' on <Image> was hoisted to ViewModel stub #behavior_TintColorBehavior.
_Port platform drawing/handlers into Platforms/*.st or talkdsl.interop.json._

**Category:** `Behavior`

**Suggested Smalltalk**

```smalltalk
"Stub for MAUI Behavior TintColorBehavior on <Image>."
"In view:dispatch: wire the control event, e.g.:"
"  onTap: [ dispatch value: #behavior_TintColorBehavior ];"
#behavior_TintColorBehavior -> [
    model at: #status putImmutable: 'TODO: implement TintColorBehavior'.
].
```

**Host / emitter notes**

Wire a widget event on <Image> (onTap:/onChange:/onSubmit:) that dispatches #behavior_TintColorBehavior. Ensure LiveDesktop and emitters invoke the block.

**Agent prompt**

```
TalkDSL MAUI migration gap (Behavior).
Source: /Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/BehaviorsDemos/BehaviorsDemos/Views/XAML/PlatformBehaviorPage.xaml:22
MAUI type: TintColorBehavior on <Image>
Suggested message: #behavior_TintColorBehavior
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[AttachedNumericValidationPage]** (`BehaviorsDemos/Views/XAML/AttachedNumericValidationPage.xaml`): No matching ViewModel found for 'AttachedNumericValidationPage'. Synthesizing MVU model keys from XAML bindings.
- **[MainPage]** (`BehaviorsDemos/Views/XAML/MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.
- **[NumericValidationPage]** (`BehaviorsDemos/Views/XAML/NumericValidationPage.xaml`): No matching ViewModel found for 'NumericValidationPage'. Synthesizing MVU model keys from XAML bindings.
- **[NumericValidationStylePage]** (`BehaviorsDemos/Views/XAML/NumericValidationStylePage.xaml`): No matching ViewModel found for 'NumericValidationStylePage'. Synthesizing MVU model keys from XAML bindings.
- **[PlatformBehaviorPage]** (`BehaviorsDemos/Views/XAML/PlatformBehaviorPage.xaml`): No matching ViewModel found for 'PlatformBehaviorPage'. Synthesizing MVU model keys from XAML bindings.
- **[StaticResource:SelectedItemConverter]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/BehaviorsDemos/`): Resource 'SelectedItemConverter' was referenced but not found in App/Resources dictionaries.
- **[StaticResource:DemoCardTemplate]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/BehaviorsDemos/`): Resource 'DemoCardTemplate' was referenced but not found in App/Resources dictionaries.
- **[Grid]** (`BehaviorsDemos/Views/XAML/AttachedNumericValidationPage.xaml:7`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`BehaviorsDemos/Views/XAML/EventToCommandBehaviorPage.xaml:16`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`BehaviorsDemos/Views/XAML/EventToCommandBehaviorPage.xaml:26`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[CollectionView.ItemTemplate]** (`BehaviorsDemos/Views/XAML/EventToCommandBehaviorPage.xaml:27`): Custom <CollectionView.ItemTemplate> simplified to TalkDSL ListView string rows. _Suggestion: For rich row layouts, map over the collection in view:dispatch: or extend ListView._
- **[Grid]** (`BehaviorsDemos/Views/XAML/MainPage.xaml:72`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`BehaviorsDemos/Views/XAML/MainPage.xaml:87`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`BehaviorsDemos/Views/XAML/NumericValidationPage.xaml:7`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`BehaviorsDemos/Views/XAML/NumericValidationStylePage.xaml:18`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`BehaviorsDemos/Views/XAML/PlatformBehaviorPage.xaml:7`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`BehaviorsDemos/Views/XAML/PlatformBehaviorPage.xaml:29`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[EventToCommandBehaviorPage]** (`BehaviorsDemos/Views/XAML/EventToCommandBehaviorPage.xaml`): Paired ContentPage 'EventToCommandBehaviorPage' with ViewModel 'HomePageViewModel' (2 state properties, 1 commands).
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/BehaviorsDemos/`): Loaded 52 resource value(s) and 53 style(s) for MAUI visual parity.
- **[NumericValidationBehavior]** (`BehaviorsDemos/Views/XAML/NumericValidationPage.xaml:22`): Custom Behavior 'NumericValidationBehavior' on <Entry> was hoisted to ViewModel stub #behavior_NumericValidationBehavior. _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[MauiInteractionHoister]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/BehaviorsDemos/`): Hoisted 3 Behavior/Effect/VSM/Trigger/gesture attachment(s) into ViewModel state/commands.
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/BehaviorsDemos/BehaviorsDemos-TalkDSL`): Verified BehaviorsDemosApp parses cleanly and evaluates init + view:dispatch: (a ScrollView(children: 1)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/BehaviorsDemos/BehaviorsDemos-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/BehaviorsDemos/BehaviorsDemos-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
