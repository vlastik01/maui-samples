# TalkDSL MAUI Migration Report — SolitaireEncryption

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/SolitaireEncryption/SolitaireEncryption`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/SolitaireEncryption/SolitaireEncryption-TalkDSL`
- **Entry MVU class:** `SolitairePageApp`
- **Project manifest:** `SolitaireEncryptionProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **1**
- State properties migrated: **2**
- Commands migrated: **0**
- Widgets mapped: **33**
- Diagnostics: **0** gap(s), **4** warning(s), **3** info
- Style catalog: **18** resource value(s), **15** style(s)
- Resources resolved: **11**, unresolved: **0**
- Interactions hoisted: **0**

## Styles & resources

- Resolved `Overline`
- Resolved `AppTitle`
- Resolved `Body`
- Resolved `Card`
- Resolved `FieldLabel`
- Resolved `PrimaryButton`
- Resolved `SecondaryButton`
- Resolved `Tape`
- Resolved `ResultEntry`
- Resolved `Suit`
- Resolved `RedSuit`

## Migration Gaps (Manual Follow-up Required)

_None._

## Warnings (Simplified / Best-Effort Mappings)

- **[SolitairePage]** (`SolitairePage.xaml`): No matching ViewModel found for 'SolitairePage'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`SolitairePage.xaml:8`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`SolitairePage.xaml:13`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`SolitairePage.xaml:51`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 21 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/SolitaireEncryption/SolitaireEncryption`): Loaded 18 resource value(s) and 15 style(s) for MAUI visual parity.
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/SolitaireEncryption/SolitaireEncryption-TalkDSL`): Verified SolitairePageApp parses cleanly and evaluates init + view:dispatch: (a VerticalStack(children: 2)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/SolitaireEncryption/SolitaireEncryption-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/SolitaireEncryption/SolitaireEncryption-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
