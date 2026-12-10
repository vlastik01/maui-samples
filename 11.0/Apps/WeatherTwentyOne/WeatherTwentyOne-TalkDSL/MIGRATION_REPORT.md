# TalkDSL MAUI Migration Report — WeatherTwentyOne

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WeatherTwentyOne/src/WeatherTwentyOne`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WeatherTwentyOne/WeatherTwentyOne-TalkDSL`
- **Entry MVU class:** `HomePageApp`
- **Project manifest:** `WeatherTwentyOneProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **4**
- State properties migrated: **11**
- Commands migrated: **7**
- Widgets mapped: **51**
- Diagnostics: **11** gap(s), **16** warning(s), **18** info
- Style catalog: **32** resource value(s), **20** style(s)
- Resources resolved: **5**, unresolved: **2**
- Interactions hoisted: **4**

## Styles & resources

- Resolved `Background_Mid`
- Resolved `Neutral`
- Resolved `Primary`
- Resolved `White`
- Resolved `NeutralDarker`
- **Unresolved** `FavTemplate`
- **Unresolved** `ThemeRadioTemplate`

## Behaviors / Effects / VSM / Triggers (hoisted to ViewModel)

- **[Gesture]** `TapGestureRecognizer` on `<Grid>` → #selectUnits (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WeatherTwentyOne/src/WeatherTwentyOne/Pages/SettingsPage.xaml:61`): TapGestureRecognizer → #selectUnits.
- **[Gesture]** `TapGestureRecognizer` on `<Grid>` → #selectUnits (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WeatherTwentyOne/src/WeatherTwentyOne/Pages/SettingsPage.xaml:72`): TapGestureRecognizer → #selectUnits.
- **[Gesture]** `TapGestureRecognizer` on `<Grid>` → #selectUnits (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WeatherTwentyOne/src/WeatherTwentyOne/Pages/SettingsPage.xaml:82`): TapGestureRecognizer → #selectUnits.
- **[Gesture]** `TapGestureRecognizer` on `<Label>` → #tapped (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WeatherTwentyOne/src/WeatherTwentyOne/Pages/SettingsPage.xaml:94`): TapGestureRecognizer → #tapped.

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WeatherTwentyOne/WeatherTwentyOne-TalkDSL/MigrationGaps`

### [NuGet:Microsoft.Toolkit.Uwp.Notifications] (`WeatherTwentyOne.csproj`)

External NuGet package 'Microsoft.Toolkit.Uwp.Notifications' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package Microsoft.Toolkit.Uwp.Notifications — call via Cmd/Task after interop wiring."
#callNotifications -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'Microsoft.Toolkit.Uwp.Notifications not wired yet.'
].
```

**Host / emitter notes**

Package 'Microsoft.Toolkit.Uwp.Notifications' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "Microsoft.Toolkit.Uwp.Notifications",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: WeatherTwentyOne.csproj
MAUI type: Microsoft.Toolkit.Uwp.Notifications on <App>
Suggested message: #callNotifications
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NuGet:PInvoke.User32] (`WeatherTwentyOne.csproj`)

External NuGet package 'PInvoke.User32' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package PInvoke.User32 — call via Cmd/Task after interop wiring."
#callUser32 -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'PInvoke.User32 not wired yet.'
].
```

**Host / emitter notes**

Package 'PInvoke.User32' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "PInvoke.User32",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: WeatherTwentyOne.csproj
MAUI type: PInvoke.User32 on <App>
Suggested message: #callUser32
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [QuitCommand] (`ViewModels/HomeViewModel.cs:14`)

Unsupported C# statement: `Application.Current.Quit();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: QuitCommand"
"Unsupported C# statement: `Application.Current.Quit();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: ViewModels/HomeViewModel.cs:14
MAUI type: QuitCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [ToggleModeCommand] (`ViewModels/HomeViewModel.cs:46`)

Unsupported C# statement: `App.Current.UserAppTheme = App.Current.UserAppTheme == AppTheme.Light ? AppTheme.Dark : AppTheme....`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: ToggleModeCommand"
"Unsupported C# statement: `App.Current.UserAppTheme = App.Current.UserAppTheme == AppTheme.Light ? AppTheme.Dark : AppTheme....`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: ViewModels/HomeViewModel.cs:46
MAUI type: ToggleModeCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [CurrentWidget] (`Pages/HomePage.xaml:51`)

MAUI control <CurrentWidget> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: CurrentWidget"
"MAUI control <CurrentWidget> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/HomePage.xaml:51
MAUI type: CurrentWidget on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [WindLiveWidget] (`Pages/HomePage.xaml:53`)

MAUI control <WindLiveWidget> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: WindLiveWidget"
"MAUI control <WindLiveWidget> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/HomePage.xaml:53
MAUI type: WindLiveWidget on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [CurrentWidget] (`Pages/HomePage.xaml:59`)

MAUI control <CurrentWidget> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: CurrentWidget"
"MAUI control <CurrentWidget> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/HomePage.xaml:59
MAUI type: CurrentWidget on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Next24HrWidget] (`Pages/HomePage.xaml:64`)

MAUI control <Next24HrWidget> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Next24HrWidget"
"MAUI control <Next24HrWidget> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/HomePage.xaml:64
MAUI type: Next24HrWidget on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Next7DWidget] (`Pages/HomePage.xaml:65`)

MAUI control <Next7DWidget> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Next7DWidget"
"MAUI control <Next7DWidget> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/HomePage.xaml:65
MAUI type: Next7DWidget on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [WidgetsPanel] (`Pages/HomePage.xaml:71`)

MAUI control <WidgetsPanel> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: WidgetsPanel"
"MAUI control <WidgetsPanel> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/HomePage.xaml:71
MAUI type: WidgetsPanel on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [WidgetsPanel] (`Pages/MapPage.xaml:20`)

MAUI control <WidgetsPanel> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: WidgetsPanel"
"MAUI control <WidgetsPanel> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/MapPage.xaml:20
MAUI type: WidgetsPanel on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[VerticalStackLayout]** (`Views/CurrentWidget.xaml:1`): Skipping XAML root <VerticalStackLayout>; migrates ContentPage / *Page roots (not Shell/ContentView).
- **[VerticalStackLayout]** (`Views/Next24HrWidget.xaml:1`): Skipping XAML root <VerticalStackLayout>; migrates ContentPage / *Page roots (not Shell/ContentView).
- **[VerticalStackLayout]** (`Views/Next7DWidget.xaml:1`): Skipping XAML root <VerticalStackLayout>; migrates ContentPage / *Page roots (not Shell/ContentView).
- **[Grid]** (`Views/WidgetsPanel.xaml:1`): Skipping XAML root <Grid>; migrates ContentPage / *Page roots (not Shell/ContentView).
- **[VerticalStackLayout]** (`Views/WindLiveWidget.xaml:1`): Skipping XAML root <VerticalStackLayout>; migrates ContentPage / *Page roots (not Shell/ContentView).
- **[MapPage]** (`Pages/MapPage.xaml`): No matching ViewModel found for 'MapPage'. Synthesizing MVU model keys from XAML bindings.
- **[StaticResource:FavTemplate]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WeatherTwentyOne/src/WeatherTwentyOne`): Resource 'FavTemplate' was referenced but not found in App/Resources dictionaries.
- **[StaticResource:ThemeRadioTemplate]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WeatherTwentyOne/src/WeatherTwentyOne`): Resource 'ThemeRadioTemplate' was referenced but not found in App/Resources dictionaries.
- **[Grid]** (`Pages/HomePage.xaml:33`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/MapPage.xaml:10`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/SettingsPage.xaml:43`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/SettingsPage.xaml:140`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/SettingsPage.xaml:59`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/SettingsPage.xaml:70`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/SettingsPage.xaml:80`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/SettingsPage.xaml:101`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 38 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[AppShell]** (`AppShell.xaml`): AppShell defines 8 ShellContent routes; multi-page Shell navigation is not automatically wired in MVP. _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[FavoritesPage]** (`Pages/FavoritesPage.xaml`): Paired ContentPage 'FavoritesPage' with ViewModel 'FavoritesViewModel' (1 state properties, 0 commands).
- **[HomePage]** (`Pages/HomePage.xaml`): Paired ContentPage 'HomePage' with ViewModel 'HomeViewModel' (2 state properties, 5 commands).
- **[SettingsPage]** (`Pages/SettingsPage.xaml`): Paired ContentPage 'SettingsPage' with ViewModel 'SettingsViewModel' (1 state properties, 1 commands).
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WeatherTwentyOne/src/WeatherTwentyOne`): Loaded 32 resource value(s) and 20 style(s) for MAUI visual parity.
- **[MauiInteractionHoister]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WeatherTwentyOne/src/WeatherTwentyOne`): Hoisted 4 Behavior/Effect/VSM/Trigger/gesture attachment(s) into ViewModel state/commands.
- **[Grid.StackedCell]** (`Pages/HomePage.xaml:39`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid.StackedCell]** (`Pages/MapPage.xaml:16`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[WebView]** (`Pages/MapPage.xaml:16`): MAUI <WebView> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Grid.StackedCell]** (`Pages/SettingsPage.xaml:63`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid.StackedCell]** (`Pages/SettingsPage.xaml:74`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid.StackedCell]** (`Pages/SettingsPage.xaml:84`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid.StackedCell]** (`Pages/SettingsPage.xaml:102`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[RadioButton]** (`Pages/SettingsPage.xaml:109`): MAUI <RadioButton> → TalkDSL RadioButton (isChecked:/text:/group:/onChange:). _Suggestion: Keep exclusive selection in update:model:; fire onChange only when checked._
- **[RadioButton]** (`Pages/SettingsPage.xaml:117`): MAUI <RadioButton> → TalkDSL RadioButton (isChecked:/text:/group:/onChange:). _Suggestion: Keep exclusive selection in update:model:; fire onChange only when checked._
- **[RadioButton]** (`Pages/SettingsPage.xaml:125`): MAUI <RadioButton> → TalkDSL RadioButton (isChecked:/text:/group:/onChange:). _Suggestion: Keep exclusive selection in update:model:; fire onChange only when checked._
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WeatherTwentyOne/WeatherTwentyOne-TalkDSL`): Verified HomePageApp parses cleanly and evaluates init + view:dispatch: (a VerticalStack(children: 1)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WeatherTwentyOne/WeatherTwentyOne-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/WeatherTwentyOne/WeatherTwentyOne-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
