# TalkDSL MAUI Migration Report — TabbedPageWithNavigationPage

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPageWithNavigationPage/TabbedPageWithNavigationPage`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPageWithNavigationPage/TabbedPageWithNavigationPage-TalkDSL`
- **Entry MVU class:** `TabbedPageWithNavigationPageApp`
- **Project manifest:** `TabbedPageWithNavigationPageProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **5**
- State properties migrated: **8**
- Commands migrated: **0**
- Widgets mapped: **62**
- Diagnostics: **1** gap(s), **14** warning(s), **3** info
- Style catalog: **52** resource value(s), **57** style(s)
- Resources resolved: **15**, unresolved: **1**
- Interactions hoisted: **0**

## Styles & resources

- Resolved `DemoLayout`
- Resolved `DemoHeader`
- Resolved `Eyebrow`
- Resolved `Title1`
- Resolved `Lead`
- Resolved `DemoSurface`
- Resolved `SectionHeader`
- Resolved `SettingRow`
- Resolved `SettingIconTile`
- Resolved `SettingIcon`
- Resolved `Headline`
- Resolved `Caption`
- Resolved `White`
- Resolved `SettingValue`
- Resolved `TonalButton`
- **Unresolved** `AppointmentTemplate`

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPageWithNavigationPage/TabbedPageWithNavigationPage-TalkDSL/MigrationGaps`

### [TodayPage] (`MainPage.xaml:3`)

MAUI control <TodayPage> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: TodayPage"
"MAUI control <TodayPage> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: MainPage.xaml:3
MAUI type: TodayPage on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[MainPage]** (`MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.
- **[SchedulePage]** (`SchedulePage.xaml`): No matching ViewModel found for 'SchedulePage'. Synthesizing MVU model keys from XAML bindings.
- **[SettingsPage]** (`SettingsPage.xaml`): No matching ViewModel found for 'SettingsPage'. Synthesizing MVU model keys from XAML bindings.
- **[TodayPage]** (`TodayPage.xaml`): No matching ViewModel found for 'TodayPage'. Synthesizing MVU model keys from XAML bindings.
- **[UpcomingAppointmentsPage]** (`UpcomingAppointmentsPage.xaml`): No matching ViewModel found for 'UpcomingAppointmentsPage'. Synthesizing MVU model keys from XAML bindings.
- **[StaticResource:AppointmentTemplate]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPageWithNavigationPage/TabbedPageWithNavigationPage`): Resource 'AppointmentTemplate' was referenced but not found in App/Resources dictionaries.
- **[Grid]** (`SchedulePage.xaml:8`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`SettingsPage.xaml:29`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`SettingsPage.xaml:46`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`SettingsPage.xaml:63`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`SettingsPage.xaml:76`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`SettingsPage.xaml:89`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`TodayPage.xaml:9`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`UpcomingAppointmentsPage.xaml:8`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 21 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPageWithNavigationPage/TabbedPageWithNavigationPage`): Loaded 52 resource value(s) and 57 style(s) for MAUI visual parity.
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPageWithNavigationPage/TabbedPageWithNavigationPage-TalkDSL`): Verified TabbedPageWithNavigationPageApp parses cleanly and evaluates init + view:dispatch: (a VerticalStack(children: 2)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPageWithNavigationPage/TabbedPageWithNavigationPage-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPageWithNavigationPage/TabbedPageWithNavigationPage-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
