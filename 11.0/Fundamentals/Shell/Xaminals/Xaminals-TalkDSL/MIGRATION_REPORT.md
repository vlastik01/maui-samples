# TalkDSL MAUI Migration Report — Xaminals

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/Shell/Xaminals`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/Shell/Xaminals/Xaminals-TalkDSL`
- **Entry MVU class:** `CatsPageApp`
- **Project manifest:** `XaminalsProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **11**
- State properties migrated: **4**
- Commands migrated: **2**
- Widgets mapped: **26**
- Diagnostics: **6** gap(s), **18** warning(s), **10** info
- Style catalog: **37** resource value(s), **17** style(s)
- Resources resolved: **5**, unresolved: **1**
- Interactions hoisted: **0**

## Styles & resources

- Resolved `Body`
- Resolved `Card`
- Resolved `SectionHeader`
- Resolved `FeatureDot`
- Resolved `AboutLight`
- **Unresolved** `AnimalTemplate`

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/Shell/Xaminals/Xaminals-TalkDSL/MigrationGaps`

### [BackCommand] (`ViewModels/MonkeyDetailViewModel.cs:1`)

Unsupported await expression: `await Shell.Current.GoToAsync("..");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: BackCommand"
"Unsupported await expression: `await Shell.Current.GoToAsync("..");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: ViewModels/MonkeyDetailViewModel.cs:1
MAUI type: BackCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AnimalDetailView] (`Views/BearDetailPage.xaml:9`)

MAUI control <AnimalDetailView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AnimalDetailView"
"MAUI control <AnimalDetailView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/BearDetailPage.xaml:9
MAUI type: AnimalDetailView on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AnimalDetailView] (`Views/CatDetailPage.xaml:8`)

MAUI control <AnimalDetailView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AnimalDetailView"
"MAUI control <AnimalDetailView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/CatDetailPage.xaml:8
MAUI type: AnimalDetailView on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AnimalDetailView] (`Views/DogDetailPage.xaml:8`)

MAUI control <AnimalDetailView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AnimalDetailView"
"MAUI control <AnimalDetailView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/DogDetailPage.xaml:8
MAUI type: AnimalDetailView on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AnimalDetailView] (`Views/ElephantDetailPage.xaml:9`)

MAUI control <AnimalDetailView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AnimalDetailView"
"MAUI control <AnimalDetailView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/ElephantDetailPage.xaml:9
MAUI type: AnimalDetailView on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AnimalDetailView] (`Views/MonkeyDetailPage.xaml:16`)

MAUI control <AnimalDetailView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AnimalDetailView"
"MAUI control <AnimalDetailView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/MonkeyDetailPage.xaml:16
MAUI type: AnimalDetailView on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[ContentView]** (`Controls/AnimalDetailView.xaml:3`): Skipping XAML root <ContentView>; migrates ContentPage / *Page roots (not Shell/ContentView).
- **[ContentView]** (`Controls/FlyoutFooter.xaml:2`): Skipping XAML root <ContentView>; migrates ContentPage / *Page roots (not Shell/ContentView).
- **[ContentView]** (`Controls/FlyoutHeader.xaml:2`): Skipping XAML root <ContentView>; migrates ContentPage / *Page roots (not Shell/ContentView).
- **[AboutPage]** (`Views/AboutPage.xaml`): No matching ViewModel found for 'AboutPage'. Synthesizing MVU model keys from XAML bindings.
- **[BearDetailPage]** (`Views/BearDetailPage.xaml`): No matching ViewModel found for 'BearDetailPage'. Synthesizing MVU model keys from XAML bindings.
- **[BearsPage]** (`Views/BearsPage.xaml`): No matching ViewModel found for 'BearsPage'. Synthesizing MVU model keys from XAML bindings.
- **[CatDetailPage]** (`Views/CatDetailPage.xaml`): No matching ViewModel found for 'CatDetailPage'. Synthesizing MVU model keys from XAML bindings.
- **[CatsPage]** (`Views/CatsPage.xaml`): No matching ViewModel found for 'CatsPage'. Synthesizing MVU model keys from XAML bindings.
- **[DogDetailPage]** (`Views/DogDetailPage.xaml`): No matching ViewModel found for 'DogDetailPage'. Synthesizing MVU model keys from XAML bindings.
- **[DogsPage]** (`Views/DogsPage.xaml`): No matching ViewModel found for 'DogsPage'. Synthesizing MVU model keys from XAML bindings.
- **[ElephantDetailPage]** (`Views/ElephantDetailPage.xaml`): No matching ViewModel found for 'ElephantDetailPage'. Synthesizing MVU model keys from XAML bindings.
- **[ElephantsPage]** (`Views/ElephantsPage.xaml`): No matching ViewModel found for 'ElephantsPage'. Synthesizing MVU model keys from XAML bindings.
- **[MonkeysPage]** (`Views/MonkeysPage.xaml`): No matching ViewModel found for 'MonkeysPage'. Synthesizing MVU model keys from XAML bindings.
- **[StaticResource:AnimalTemplate]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/Shell/Xaminals`): Resource 'AnimalTemplate' was referenced but not found in App/Resources dictionaries.
- **[Grid]** (`Views/AboutPage.xaml:25`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/AboutPage.xaml:26`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/AboutPage.xaml:41`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/AboutPage.xaml:80`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 19 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[AppShell]** (`AppShell.xaml`): AppShell defines 6 ShellContent routes; multi-page Shell navigation is not automatically wired in MVP. _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[MonkeyDetailPage]** (`Views/MonkeyDetailPage.xaml`): Paired ContentPage 'MonkeyDetailPage' with ViewModel 'MonkeyDetailViewModel' (1 state properties, 1 commands).
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/Shell/Xaminals`): Loaded 37 resource value(s) and 17 style(s) for MAUI visual parity.
- **[Ellipse]** (`Views/AboutPage.xaml:87`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Ellipse]** (`Views/AboutPage.xaml:92`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Ellipse]** (`Views/AboutPage.xaml:97`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Ellipse]** (`Views/AboutPage.xaml:102`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Ellipse]** (`Views/AboutPage.xaml:107`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/Shell/Xaminals/Xaminals-TalkDSL`): Verified CatsPageApp parses cleanly and evaluates init + view:dispatch: (a ListView(children: 0)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/Shell/Xaminals/Xaminals-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Fundamentals/Shell/Xaminals/Xaminals-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
