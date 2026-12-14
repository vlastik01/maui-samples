# TalkDSL MAUI Migration Report — ShellFlyoutSample

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/ShellFlyoutSample/ShellFlyoutSample`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/ShellFlyoutSample/ShellFlyoutSample-TalkDSL`
- **Entry MVU class:** `ShellFlyoutSampleApp`
- **Project manifest:** `ShellFlyoutSampleProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **1**
- State properties migrated: **2**
- Commands migrated: **0**
- Widgets mapped: **36**
- Diagnostics: **1** gap(s), **9** warning(s), **3** info
- Style catalog: **56** resource value(s), **56** style(s)
- Resources resolved: **15**, unresolved: **0**
- Interactions hoisted: **0**

## Styles & resources

- Resolved `DemoLayout`
- Resolved `HeroStart`
- Resolved `HeroEnd`
- Resolved `Title1`
- Resolved `Body`
- Resolved `DemoSurface`
- Resolved `SectionHeader`
- Resolved `IconTile`
- Resolved `Violet`
- Resolved `Icon`
- Resolved `Caption`
- Resolved `Headline`
- Resolved `Blue`
- Resolved `Teal`
- Resolved `BodySecondary`

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/ShellFlyoutSample/ShellFlyoutSample-TalkDSL/MigrationGaps`

### [AppShell] (`AppShell.xaml`)

AppShell defines 4 ShellContent routes; multi-page Shell navigation is not automatically wired in MVP.
_Each ContentPage is emitted as its own SmalltalkMVUApp class; compose tabs/routes in a root MVU model. Pick a Gallery page in Projects.st #entryClass._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AppShell"
"AppShell defines 4 ShellContent routes; multi-page Shell navigation is not automatically wired in MVP."
^ model
```

**Host / emitter notes**

Each ContentPage is emitted as its own SmalltalkMVUApp class; compose tabs/routes in a root MVU model. Pick a Gallery page in Projects.st #entryClass.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: AppShell.xaml
MAUI type: AppShell on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[ContentView]** (`Controls/FlyoutHeader.xaml:2`): Skipping XAML root <ContentView>; migrates ContentPage / *Page roots (not Shell/ContentView).
- **[OnCounterClicked]** (`MainPage.xaml.cs`): Code-behind event handler 'OnCounterClicked' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[MainPage]** (`MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`MainPage.xaml:8`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:22`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:37`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:81`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:101`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:122`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 19 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/ShellFlyoutSample/ShellFlyoutSample`): Loaded 56 resource value(s) and 56 style(s) for MAUI visual parity.
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/ShellFlyoutSample/ShellFlyoutSample-TalkDSL`): Verified ShellFlyoutSampleApp parses cleanly and evaluates init + view:dispatch: (a ScrollView(children: 1)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/ShellFlyoutSample/ShellFlyoutSample-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/ShellFlyoutSample/ShellFlyoutSample-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
