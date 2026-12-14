# TalkDSL MAUI Migration Report — TabbedPage

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPage/TabbedPage`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPage/TabbedPage-TalkDSL`
- **Entry MVU class:** `AppTabbedPageApp`
- **Project manifest:** `TabbedPageProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **2**
- State properties migrated: **4**
- Commands migrated: **0**
- Widgets mapped: **37**
- Diagnostics: **1** gap(s), **10** warning(s), **3** info
- Style catalog: **52** resource value(s), **55** style(s)
- Resources resolved: **15**, unresolved: **1**
- Interactions hoisted: **0**

## Styles & resources

- Resolved `DemoLayout`
- Resolved `DemoHeader`
- Resolved `Eyebrow`
- Resolved `Title1`
- Resolved `Lead`
- Resolved `DemoSurface`
- Resolved `IconTile`
- Resolved `Icon`
- Resolved `Headline`
- Resolved `Caption`
- Resolved `SectionHeader`
- Resolved `HierarchyIcon`
- Resolved `HierarchyType`
- Resolved `Card`
- Resolved `BodySecondary`
- **Unresolved** `TabOne`

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPage/TabbedPage-TalkDSL/MigrationGaps`

### [NavigationPage] (`AppTabbedPage.xaml:9`)

MAUI control <NavigationPage> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: NavigationPage"
"MAUI control <NavigationPage> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: AppTabbedPage.xaml:9
MAUI type: NavigationPage on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[OnCounterClicked]** (`MainPage.xaml.cs`): Code-behind event handler 'OnCounterClicked' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[AppTabbedPage]** (`AppTabbedPage.xaml`): No matching ViewModel found for 'AppTabbedPage'. Synthesizing MVU model keys from XAML bindings.
- **[MainPage]** (`MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.
- **[StaticResource:TabOne]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPage/TabbedPage`): Resource 'TabOne' was referenced but not found in App/Resources dictionaries.
- **[Grid]** (`MainPage.xaml:19`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:36`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:65`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:76`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:94`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:113`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 19 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPage/TabbedPage`): Loaded 52 resource value(s) and 55 style(s) for MAUI visual parity.
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPage/TabbedPage-TalkDSL`): Verified AppTabbedPageApp parses cleanly and evaluates init + view:dispatch: (a Label(children: 0)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPage/TabbedPage-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPage/TabbedPage-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
