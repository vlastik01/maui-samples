# TalkDSL MAUI Migration Report — ClassHierarchy

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/ClassHierarchy/ClassHierarchy`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/ClassHierarchy/ClassHierarchy-TalkDSL`
- **Entry MVU class:** `ClassHierarchyApp`
- **Project manifest:** `ClassHierarchyProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **0**
- State properties migrated: **1**
- Commands migrated: **0**
- Widgets mapped: **706**
- Diagnostics: **0** gap(s), **0** warning(s), **4** info
- Style catalog: **52** resource value(s), **52** style(s)
- Resources resolved: **0**, unresolved: **0**
- Interactions hoisted: **0**

## Styles & resources

_No StaticResource/DynamicResource lookups during this migrate._

## Migration Gaps (Manual Follow-up Required)

_None._

## Warnings (Simplified / Best-Effort Mappings)

_None._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 21 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/ClassHierarchy/ClassHierarchy`): Loaded 52 resource value(s) and 52 style(s) for MAUI visual parity.
- **[ClassHierarchy]** (`ClassHierarchyPage.cs`): Detected code-only C# reflection page 'ClassHierarchyPage'; pre-extracted 696 indented Microsoft.Maui.Controls types into pure TalkDSL data.
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/ClassHierarchy/ClassHierarchy-TalkDSL`): Verified ClassHierarchyApp parses cleanly and evaluates init + view:dispatch: (a VerticalStack(children: 2)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/ClassHierarchy/ClassHierarchy-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/ClassHierarchy/ClassHierarchy-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
