# TalkDSL MAUI Migration Report — EmployeeDirectory

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/EmployeeDirectory/EmployeeDirectory`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/EmployeeDirectory/EmployeeDirectory-TalkDSL`
- **Entry MVU class:** `EmployeeListXamlApp`
- **Project manifest:** `EmployeeDirectoryProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **4**
- State properties migrated: **25**
- Commands migrated: **0**
- Widgets mapped: **31**
- Diagnostics: **0** gap(s), **14** warning(s), **8** info
- Style catalog: **38** resource value(s), **29** style(s)
- Resources resolved: **2**, unresolved: **0**
- Interactions hoisted: **0**

## Styles & resources

- Resolved `Primary`
- Resolved `White`

## Migration Gaps (Manual Follow-up Required)

_None._

## Warnings (Simplified / Best-Effort Mappings)

- **[OnSelectionChanged]** (`Views/Xaml/EmployeeListXaml.xaml.cs`): Code-behind event handler 'OnSelectionChanged' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[OnFavoriteClicked]** (`Views/Xaml/EmployeeXaml.xaml.cs`): Code-behind event handler 'OnFavoriteClicked' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[OnCancelClicked]** (`Views/Xaml/EmployeeXaml.xaml.cs`): Code-behind event handler 'OnCancelClicked' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[OnLoginClicked]** (`Views/Xaml/LoginXaml.xaml.cs`): Code-behind event handler 'OnLoginClicked' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[OnHelpClicked]** (`Views/Xaml/LoginXaml.xaml.cs`): Code-behind event handler 'OnHelpClicked' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[OnValueChanged]** (`Views/Xaml/SearchListXaml.xaml.cs`): Code-behind event handler 'OnValueChanged' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[OnItemSelected]** (`Views/Xaml/SearchListXaml.xaml.cs`): Code-behind event handler 'OnItemSelected' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[LoginXaml]** (`Views/Xaml/LoginXaml.xaml`): No matching ViewModel found for 'LoginXaml'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`Views/Xaml/EmployeeListXaml.xaml:9`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[CollectionView.ItemTemplate]** (`Views/Xaml/EmployeeListXaml.xaml:11`): Custom <CollectionView.ItemTemplate> simplified to TalkDSL ListView string rows. _Suggestion: For rich row layouts, map over the collection in view:dispatch: or extend ListView._
- **[CollectionView.ItemTemplate]** (`Views/Xaml/EmployeeXaml.xaml:40`): Custom <CollectionView.ItemTemplate> simplified to TalkDSL ListView string rows. _Suggestion: For rich row layouts, map over the collection in view:dispatch: or extend ListView._
- **[Grid]** (`Views/Xaml/LoginXaml.xaml:8`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/Xaml/SearchListXaml.xaml:4`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[CollectionView.ItemTemplate]** (`Views/Xaml/SearchListXaml.xaml:6`): Custom <CollectionView.ItemTemplate> simplified to TalkDSL ListView string rows. _Suggestion: For rich row layouts, map over the collection in view:dispatch: or extend ListView._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 17 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[EmployeeListXaml]** (`Views/Xaml/EmployeeListXaml.xaml`): Paired ContentPage 'EmployeeListXaml' with ViewModel 'PersonViewModel' (3 state properties, 0 commands).
- **[EmployeeXaml]** (`Views/Xaml/EmployeeXaml.xaml`): Paired ContentPage 'EmployeeXaml' with ViewModel 'PersonViewModel' (3 state properties, 0 commands).
- **[SearchListXaml]** (`Views/Xaml/SearchListXaml.xaml`): Paired ContentPage 'SearchListXaml' with ViewModel 'PersonViewModel' (3 state properties, 0 commands).
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/EmployeeDirectory/EmployeeDirectory`): Loaded 38 resource value(s) and 29 style(s) for MAUI visual parity.
- **[Grid.StackedCell]** (`Views/Xaml/EmployeeListXaml.xaml:11`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[ScrollView.IsVisible]** (`Views/Xaml/EmployeeListXaml.xaml:81`): IsVisible=False mapped to opacity: 0 (layout space may still be reserved).
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/EmployeeDirectory/EmployeeDirectory-TalkDSL`): Verified EmployeeListXamlApp parses cleanly and evaluates init + view:dispatch: (a VerticalStack(children: 1)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/EmployeeDirectory/EmployeeDirectory-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/EmployeeDirectory/EmployeeDirectory-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
