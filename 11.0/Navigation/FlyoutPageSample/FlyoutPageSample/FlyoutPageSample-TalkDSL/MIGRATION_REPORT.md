# TalkDSL MAUI Migration Report — FlyoutPageSample

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/FlyoutPageSample-TalkDSL`
- **Entry MVU class:** `MigratedFlyoutApp`
- **Project manifest:** `FlyoutPageSampleProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)
- **Flyout route:** `FlyoutAgent` classified, `FlyoutAgent` final, promoted: no
- **Emission gate:** passed
- **dotnet build gate:** failed
- **Route audit:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/FlyoutPageSample-TalkDSL/FLYOUT_ROUTE.md`

## Flyout route

- is-presented: FlyoutPage.IsPresented is not set. Deterministic routing needs IsPresented bound to the boolean IsFlyoutOpen state. (AppFlyout.xaml)
- menu-selection: The flyout has no menu command that selects a route. Deterministic routing needs item selection stored in the model. (AppFlyout.xaml)
- unsupported-widget: <FlyoutMenuPage> is not a built-in TalkDSL widget, so the parser, desktop SplitView host, and native emitters cannot render it as authored. (AppFlyout.xaml:6)
- unsupported-widget: <MainPage> is not a built-in TalkDSL widget, so the parser, desktop SplitView host, and native emitters cannot render it as authored. (AppFlyout.xaml:11)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/iOS/SceneDelegate.cs)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/MacCatalyst/SceneDelegate.cs)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/Tizen/Main.cs)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/Tizen/tizen-manifest.xml)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/Windows/Package.appxmanifest)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/Windows/app.manifest)

Verification errors:

- dotnet build timed out: /Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/FlyoutPageSample-TalkDSL/Generated/FlyoutPageSample/CSharp/FlyoutPageSample.csproj
- dotnet build failed (1) for FlyoutPageSample.csproj: youtPageSample/FlyoutPageSample-TalkDSL/Generated/FlyoutPageSample/CSharpDesktop/FlyoutPageSample.csproj]
/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/FlyoutPageSample-TalkDSL/Generated/FlyoutPageSample/CSharpDesktop/TalkDSLDesktopRuntime.cs(4223,20): error CS0120: An object reference is required for the non-static field, method, or property 'TalkDSLMvuWindow.ParseBrush(object?)' [/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/FlyoutPageSample-TalkDSL/Generated/FlyoutPageSample/CSharpDesktop/FlyoutPageSample.csproj]
/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/FlyoutPageSample-TalkDSL/Generated/FlyoutPageSample/CSharpDesktop/TalkDSLDesktopRuntime.cs(4225,22): error CS0120: An object reference is required for the non-static field, method, or property 'TalkDSLMvuWindow.ParseBrush(object?)' [/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/FlyoutPageSample-TalkDSL/Generated/FlyoutPageSample/CSharpDesktop/FlyoutPageSample.csproj]
    2 Warning(s)
    14 Error(s)

Time Elapsed 00:00:02.22

## Summary

- Pages migrated: **3**
- State properties migrated: **3**
- Commands migrated: **3**
- Widgets mapped: **32**
- Diagnostics: **2** gap(s), **10** warning(s), **5** info
- Style catalog: **52** resource value(s), **53** style(s)
- Resources resolved: **14**, unresolved: **0**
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
- Resolved `Headline`
- Resolved `Caption`
- Resolved `Blue`
- Resolved `BodySecondary`

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/FlyoutPageSample-TalkDSL/MigrationGaps`

### [FlyoutMenuPage] (`AppFlyout.xaml:6`)

MAUI control <FlyoutMenuPage> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: FlyoutMenuPage"
"MAUI control <FlyoutMenuPage> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: AppFlyout.xaml:6
MAUI type: FlyoutMenuPage on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [MainPage] (`AppFlyout.xaml:11`)

MAUI control <MainPage> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: MainPage"
"MAUI control <MainPage> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: AppFlyout.xaml:11
MAUI type: MainPage on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[OnCounterClicked]** (`MainPage.xaml.cs`): Code-behind event handler 'OnCounterClicked' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[AppFlyout]** (`AppFlyout.xaml`): No matching ViewModel found for 'AppFlyout'. Synthesizing MVU model keys from XAML bindings.
- **[FlyoutMenuPage]** (`FlyoutMenuPage.xaml`): No matching ViewModel found for 'FlyoutMenuPage'. Synthesizing MVU model keys from XAML bindings.
- **[MainPage]** (`MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.
- **[CollectionView.ItemTemplate]** (`FlyoutMenuPage.xaml:11`): Custom <CollectionView.ItemTemplate> simplified to TalkDSL ListView string rows. _Suggestion: For rich row layouts, map over the collection in view:dispatch: or extend ListView._
- **[Grid]** (`MainPage.xaml:8`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:22`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:37`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:79`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:97`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 19 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[AppFlyout]** (`AppFlyout.xaml:1`): MAUI FlyoutPage lowered to TalkDSL Flyout (Children[0] = flyout, Children[1] = detail). IsPresented becomes #isFlyoutOpen. No FlyoutPageHandler or Microsoft.Maui dependency is emitted.
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/`): Loaded 52 resource value(s) and 53 style(s) for MAUI visual parity.
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/FlyoutPageSample-TalkDSL`): Verified MigratedFlyoutApp parses cleanly and evaluates init + view:dispatch: (a Flyout(children: 2)).
- **[St2Native]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/FlyoutPageSample-TalkDSL`): St2Native.Cli emission wrote Swift, Kotlin, C#, and C# desktop under Generated/FlyoutPageSample.

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/FlyoutPageSample-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/FlyoutPageSample-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
