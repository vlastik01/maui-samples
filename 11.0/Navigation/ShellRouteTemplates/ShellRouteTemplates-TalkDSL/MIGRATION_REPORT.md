# TalkDSL MAUI Migration Report — ShellRouteTemplates

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/ShellRouteTemplates/src`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/ShellRouteTemplates/ShellRouteTemplates-TalkDSL`
- **Entry MVU class:** `ShellRouteTemplatesApp`
- **Project manifest:** `ShellRouteTemplatesProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **3**
- State properties migrated: **7**
- Commands migrated: **1**
- Widgets mapped: **62**
- Diagnostics: **1** gap(s), **8** warning(s), **6** info
- Style catalog: **54** resource value(s), **57** style(s)
- Resources resolved: **18**, unresolved: **0**
- Interactions hoisted: **0**

## Styles & resources

- Resolved `DemoLayout`
- Resolved `DemoHeader`
- Resolved `Eyebrow`
- Resolved `Title1`
- Resolved `Lead`
- Resolved `DemoSurface`
- Resolved `Caption`
- Resolved `StatusPill`
- Resolved `Headline`
- Resolved `CodeChip`
- Resolved `Code`
- Resolved `MonospaceFont`
- Resolved `Hint`
- Resolved `Icon`
- Resolved `HintLabel`
- Resolved `Title2`
- Resolved `StatusPillLabel`
- Resolved `White`

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/ShellRouteTemplates/ShellRouteTemplates-TalkDSL/MigrationGaps`

### [NavigateAsync] (`ViewModels/MainPageViewModel.cs:1`)

Unsupported C# statement: `Shell.Current.GoToAsync(example.NavigationUri);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: NavigateAsync"
"Unsupported C# statement: `Shell.Current.GoToAsync(example.NavigationUri);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: ViewModels/MainPageViewModel.cs:1
MAUI type: NavigateAsync on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[AttributableResultPage]** (`AttributableResultPage.xaml`): No matching ViewModel found for 'AttributableResultPage'. Synthesizing MVU model keys from XAML bindings.
- **[QueryPropertyResultPage]** (`QueryPropertyResultPage.xaml`): No matching ViewModel found for 'QueryPropertyResultPage'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`AttributableResultPage.xaml:8`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`AttributableResultPage.xaml:20`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:12`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:25`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`QueryPropertyResultPage.xaml:8`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`QueryPropertyResultPage.xaml:20`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 19 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[MainPage]** (`MainPage.xaml`): Paired ContentPage 'MainPage' with ViewModel 'MainPageViewModel' (1 state properties, 1 commands).
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/ShellRouteTemplates/src`): Loaded 54 resource value(s) and 57 style(s) for MAUI visual parity.
- **[Border.IsVisible]** (`AttributableResultPage.xaml:25`): IsVisible=False mapped to opacity: 0 (layout space may still be reserved).
- **[Border.IsVisible]** (`QueryPropertyResultPage.xaml:28`): IsVisible=False mapped to opacity: 0 (layout space may still be reserved).
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/ShellRouteTemplates/ShellRouteTemplates-TalkDSL`): Verified ShellRouteTemplatesApp parses cleanly and evaluates init + view:dispatch: (a ScrollView(children: 1)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/ShellRouteTemplates/ShellRouteTemplates-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/ShellRouteTemplates/ShellRouteTemplates-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
