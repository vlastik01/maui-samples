# TalkDSL MAUI Migration Report — BugSweeper

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/BugSweeper/BugSweeper`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/BugSweeper/BugSweeper-TalkDSL`
- **Entry MVU class:** `BugSweeperApp`
- **Project manifest:** `BugSweeperProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **1**
- State properties migrated: **9**
- Commands migrated: **0**
- Widgets mapped: **51**
- Diagnostics: **0** gap(s), **3** warning(s), **5** info
- Style catalog: **42** resource value(s), **12** style(s)
- Resources resolved: **11**, unresolved: **0**
- Interactions hoisted: **0**

## Styles & resources

- Resolved `AppTitle`
- Resolved `Hint`
- Resolved `HintEmphasis`
- Resolved `StatPill`
- Resolved `StatText`
- Resolved `BoardFrame`
- Resolved `BoardClip`
- Resolved `Ribbon`
- Resolved `BannerLetter`
- Resolved `PlayAgainButton`
- Resolved `InkLight`

## Migration Gaps (Manual Follow-up Required)

_None._

## Warnings (Simplified / Best-Effort Mappings)

- **[MainPage]** (`MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`MainPage.xaml:8`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:85`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 20 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/BugSweeper/BugSweeper`): Loaded 42 resource value(s) and 12 style(s) for MAUI visual parity.
- **[Board.OverlayCell]** (`MainPage.xaml:88`): MAUI same-cell Board + ribbons + Play again → Overlay (Board kept; siblings not collapsed away). _Suggestion: gameRibbon / showPlayAgain drive ribbon and button visibility._
- **[BugBoard]** (`MainPage.xaml:90`): MAUI BugSweeper <Board> → TalkDSL BugBoard host (9×9, 10 bugs). _Suggestion: Tap = flag; double-tap = expose. boardGeneration: resets on Play again._
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/BugSweeper/BugSweeper-TalkDSL`): Verified BugSweeperApp parses cleanly and evaluates init + view:dispatch: (a VerticalStack(children: 5)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/BugSweeper/BugSweeper-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/BugSweeper/BugSweeper-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
