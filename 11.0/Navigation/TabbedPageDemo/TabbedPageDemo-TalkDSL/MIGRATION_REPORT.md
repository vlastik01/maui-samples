# TalkDSL MAUI Migration Report — TabbedPageDemo

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPageDemo/TabbedPageDemo`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPageDemo/TabbedPageDemo-TalkDSL`
- **Entry MVU class:** `TabbedPageDemoPageApp`
- **Project manifest:** `TabbedPageDemoProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **1**
- State properties migrated: **0**
- Commands migrated: **0**
- Widgets mapped: **0**
- Diagnostics: **0** gap(s), **2** warning(s), **3** info
- Style catalog: **52** resource value(s), **56** style(s)
- Resources resolved: **0**, unresolved: **0**
- Interactions hoisted: **0**

## Styles & resources

_No StaticResource/DynamicResource lookups during this migrate._

## Migration Gaps (Manual Follow-up Required)

_None._

## Warnings (Simplified / Best-Effort Mappings)

- **[TabbedPageDemoPage]** (`TabbedPageDemoPage.xaml:2`): Page has no visual content child; emitting an empty VerticalStack.
- **[TabbedPageDemoPage]** (`TabbedPageDemoPage.xaml`): No matching ViewModel found for 'TabbedPageDemoPage'. Synthesizing MVU model keys from XAML bindings.

## Info

- **[PlatformFiles]** (`Platforms/`): Found 21 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPageDemo/TabbedPageDemo`): Loaded 52 resource value(s) and 56 style(s) for MAUI visual parity.
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPageDemo/TabbedPageDemo-TalkDSL`): Verified TabbedPageDemoPageApp parses cleanly and evaluates init + view:dispatch: (a VerticalStack(children: 0)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPageDemo/TabbedPageDemo-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPageDemo/TabbedPageDemo-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
