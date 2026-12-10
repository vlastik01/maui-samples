# TalkDSL MAUI Migration Report — GameOfLife

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/GameOfLife/GameOfLife`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/GameOfLife/GameOfLife-TalkDSL`
- **Entry MVU class:** `GameOfLifeApp`
- **Project manifest:** `GameOfLifeProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **2**
- State properties migrated: **4**
- Commands migrated: **1**
- Widgets mapped: **26**
- Diagnostics: **1** gap(s), **5** warning(s), **4** info
- Style catalog: **22** resource value(s), **9** style(s)
- Resources resolved: **7**, unresolved: **0**
- Interactions hoisted: **1**

## Styles & resources

- Resolved `AppTitle`
- Resolved `Card`
- Resolved `Hint`
- Resolved `RunButton`
- Resolved `Overline`
- Resolved `Plate`
- Resolved `LabButton`

## Behaviors / Effects / VSM / Triggers (hoisted to ViewModel)

- **[Gesture]** `TapGestureRecognizer` on `<Label>` → #tapped (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/GameOfLife/GameOfLife/AboutPage.xaml:30`): TapGestureRecognizer → #tapped.

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/GameOfLife/GameOfLife-TalkDSL/MigrationGaps`

### [AbsoluteLayout] (`MainPage.xaml:30`)

MAUI control <AbsoluteLayout> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AbsoluteLayout"
"MAUI control <AbsoluteLayout> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: MainPage.xaml:30
MAUI type: AbsoluteLayout on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[AboutPage]** (`AboutPage.xaml`): No matching ViewModel found for 'AboutPage'. Synthesizing MVU model keys from XAML bindings.
- **[MainPage]** (`MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`MainPage.xaml:7`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:11`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:39`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 20 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/GameOfLife/GameOfLife`): Loaded 22 resource value(s) and 9 style(s) for MAUI visual parity.
- **[MauiInteractionHoister]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/GameOfLife/GameOfLife`): Hoisted 1 Behavior/Effect/VSM/Trigger/gesture attachment(s) into ViewModel state/commands.
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/GameOfLife/GameOfLife-TalkDSL`): Verified GameOfLifeApp parses cleanly and evaluates init + view:dispatch: (a VerticalStack(children: 4)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/GameOfLife/GameOfLife-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/GameOfLife/GameOfLife-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
