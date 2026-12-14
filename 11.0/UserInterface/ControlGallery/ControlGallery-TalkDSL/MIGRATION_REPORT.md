# TalkDSL MAUI Migration Report — ControlGallery

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL`
- **Entry MVU class:** `ControlGalleryApp`
- **Project manifest:** `ControlGalleryProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)
- **Flyout route:** `FlyoutAgent` classified, `FlyoutAgent` final, promoted: no
- **Emission gate:** passed
- **dotnet build gate:** failed
- **Route audit:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/FLYOUT_ROUTE.md`

## Flyout route

- is-presented: FlyoutPage.IsPresented is not set. Deterministic routing needs IsPresented bound to the boolean IsFlyoutOpen state. (Views/XAML/FlyoutPageDemoPage.xaml)
- menu-selection: The flyout has no menu command that selects a route. Deterministic routing needs item selection stored in the model. (Views/XAML/FlyoutPageDemoPage.xaml)
- item-template: <CollectionView> uses an ItemTemplate. Custom row templates are not a closed widget mapping. (Views/XAML/FlyoutPageDemoPage.xaml:20)
- ambiguous-binding: A RelativeSource, x:Reference, or MultiBinding is ambiguous for the deterministic MVU model. (Views/XAML/FlyoutPageDemoPage.xaml)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/iOS/SceneDelegate.cs)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/MacCatalyst/SceneDelegate.cs)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/Tizen/Main.cs)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/Tizen/tizen-manifest.xml)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/Windows/Package.appxmanifest)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/Windows/app.manifest)

Verification errors:

- dotnet build failed (1) for ControlGallery.csproj: ed/ControlGallery/CSharp/ControlGallery.csproj]

Build FAILED.

/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharp/ControlGallery.st(457,2931): error CS1001: Identifier expected [/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharp/ControlGallery.csproj]
/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharp/ControlGallery.st(3523,3016): error CS1001: Identifier expected [/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharp/ControlGallery.csproj]
/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharp/ControlGallery.st(3703,6688): error CS1001: Identifier expected [/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharp/ControlGallery.csproj]
    0 Warning(s)
    3 Error(s)

Time Elapsed 00:00:01.04
- dotnet build failed (1) for ControlGallery.csproj: proj]

Build FAILED.

/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharpDesktop/ControlGallery.st(457,2931): error CS1001: Identifier expected [/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharpDesktop/ControlGallery.csproj]
/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharpDesktop/ControlGallery.st(3523,3016): error CS1001: Identifier expected [/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharpDesktop/ControlGallery.csproj]
/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharpDesktop/ControlGallery.st(3703,6688): error CS1001: Identifier expected [/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharpDesktop/ControlGallery.csproj]
    0 Warning(s)
    3 Error(s)

Time Elapsed 00:00:00.25

## Summary

- Pages migrated: **47**
- State properties migrated: **134**
- Commands migrated: **7**
- Widgets mapped: **478**
- Diagnostics: **22** gap(s), **109** warning(s), **23** info
- Style catalog: **47** resource value(s), **47** style(s)
- Resources resolved: **31**, unresolved: **2**
- Interactions hoisted: **3**

## Styles & resources

- Resolved `DemoLayout`
- Resolved `DemoHeader`
- Resolved `Eyebrow`
- Resolved `Title1`
- Resolved `Lead`
- Resolved `DemoSurface`
- Resolved `Headline`
- Resolved `White`
- Resolved `Amber`
- Resolved `Violet`
- Resolved `Sky`
- Resolved `Value`
- Resolved `Body`
- Resolved `BodySecondary`
- Resolved `Caption`
- Resolved `Rose`
- Resolved `headerLabel`
- Resolved `TonalButton`
- Resolved `DeepBlue`
- Resolved `DeepViolet`
- Resolved `DeepTeal`
- Resolved `DeepRose`
- Resolved `DeepPink`
- Resolved `Green`
- Resolved `Blue`
- Resolved `HeroStart`
- Resolved `HeroEnd`
- Resolved `Hint`
- Resolved `HintLabel`
- Resolved `SectionHeader`
- Resolved `Orange`
- **Unresolved** `drawable`
- **Unresolved** `ColorItemTemplate`

## Behaviors / Effects / VSM / Triggers (hoisted to ViewModel)

- **[Trigger]** `DataTrigger` on `<Label>` → #isCheckedTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery/Views/XAML/CheckBoxPage.xaml:23`): DataTrigger on IsChecked==True → #isCheckedTrigger / view match.
- **[Behavior]** `RefreshView.Command` on `<RefreshView>` → #refresh (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery/Views/XAML/RefreshViewDemoPage.xaml:44`): RefreshView.Command → #refresh.
- **[Trigger]** `DataTrigger` on `<Label>` → #isToggledTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery/Views/XAML/SwitchDemoPage.xaml:23`): DataTrigger on IsToggled==True → #isToggledTrigger / view match.

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/MigrationGaps`

### [NuGet:Microsoft.AspNetCore.Components.WebView.Maui] (`ControlGallery.csproj`)

External NuGet package 'Microsoft.AspNetCore.Components.WebView.Maui' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package Microsoft.AspNetCore.Components.WebView.Maui — call via Cmd/Task after interop wiring."
#callMaui -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'Microsoft.AspNetCore.Components.WebView.Maui not wired yet.'
].
```

**Host / emitter notes**

Package 'Microsoft.AspNetCore.Components.WebView.Maui' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "Microsoft.AspNetCore.Components.WebView.Maui",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: ControlGallery.csproj
MAUI type: Microsoft.AspNetCore.Components.WebView.Maui on <App>
Suggested message: #callMaui
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [RefreshCommand] (`ViewModels/RefreshViewDemoPageViewModel.cs:1`)

Unsupported await expression: `await RefreshItemsAsync();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: RefreshCommand"
"Unsupported await expression: `await RefreshItemsAsync();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: ViewModels/RefreshViewDemoPageViewModel.cs:1
MAUI type: RefreshCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AbsoluteLayout] (`Views/XAML/AbsoluteLayoutDemoPage.xaml:16`)

MAUI control <AbsoluteLayout> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AbsoluteLayout"
"MAUI control <AbsoluteLayout> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/XAML/AbsoluteLayoutDemoPage.xaml:16
MAUI type: AbsoluteLayout on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [BlazorWebView] (`Views/XAML/BlazorWebViewDemoPage.xaml:18`)

MAUI control <BlazorWebView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: BlazorWebView"
"MAUI control <BlazorWebView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/XAML/BlazorWebViewDemoPage.xaml:18
MAUI type: BlazorWebView on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [GraphicsView] (`Views/XAML/GraphicsViewDemoPage.xaml:20`)

MAUI control <GraphicsView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: GraphicsView"
"MAUI control <GraphicsView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/XAML/GraphicsViewDemoPage.xaml:20
MAUI type: GraphicsView on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Rectangle] (`Views/XAML/HorizontalStackLayoutDemoPage.xaml:19`)

MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Rectangle"
"MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/XAML/HorizontalStackLayoutDemoPage.xaml:19
MAUI type: Rectangle on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Rectangle] (`Views/XAML/HorizontalStackLayoutDemoPage.xaml:25`)

MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Rectangle"
"MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/XAML/HorizontalStackLayoutDemoPage.xaml:25
MAUI type: Rectangle on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Rectangle] (`Views/XAML/HorizontalStackLayoutDemoPage.xaml:31`)

MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Rectangle"
"MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/XAML/HorizontalStackLayoutDemoPage.xaml:31
MAUI type: Rectangle on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [IndicatorView] (`Views/XAML/IndicatorViewDemoPage.xaml:54`)

MAUI control <IndicatorView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: IndicatorView"
"MAUI control <IndicatorView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/XAML/IndicatorViewDemoPage.xaml:54
MAUI type: IndicatorView on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Polygon] (`Views/XAML/PolygonDemoPage.xaml:16`)

MAUI control <Polygon> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Polygon"
"MAUI control <Polygon> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/XAML/PolygonDemoPage.xaml:16
MAUI type: Polygon on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Polyline] (`Views/XAML/PolylineDemoPage.xaml:16`)

MAUI control <Polyline> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Polyline"
"MAUI control <Polyline> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/XAML/PolylineDemoPage.xaml:16
MAUI type: Polyline on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Rectangle] (`Views/XAML/RectangleDemoPage.xaml:18`)

MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Rectangle"
"MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/XAML/RectangleDemoPage.xaml:18
MAUI type: Rectangle on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Rectangle] (`Views/XAML/RectangleDemoPage.xaml:22`)

MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Rectangle"
"MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/XAML/RectangleDemoPage.xaml:22
MAUI type: Rectangle on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [RefreshView] (`Views/XAML/RefreshViewDemoPage.xaml:44`)

MAUI control <RefreshView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: RefreshView"
"MAUI control <RefreshView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/XAML/RefreshViewDemoPage.xaml:44
MAUI type: RefreshView on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [SwipeView] (`Views/XAML/SwipeViewDemoPage.xaml:35`)

MAUI control <SwipeView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: SwipeView"
"MAUI control <SwipeView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/XAML/SwipeViewDemoPage.xaml:35
MAUI type: SwipeView on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [TimePicker] (`Views/XAML/TimePickerDemoPage.xaml:20`)

MAUI control <TimePicker> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: TimePicker"
"MAUI control <TimePicker> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/XAML/TimePickerDemoPage.xaml:20
MAUI type: TimePicker on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Rectangle] (`Views/XAML/VerticalStackLayoutDemoPage.xaml:19`)

MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Rectangle"
"MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/XAML/VerticalStackLayoutDemoPage.xaml:19
MAUI type: Rectangle on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Rectangle] (`Views/XAML/VerticalStackLayoutDemoPage.xaml:21`)

MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Rectangle"
"MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/XAML/VerticalStackLayoutDemoPage.xaml:21
MAUI type: Rectangle on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Rectangle] (`Views/XAML/VerticalStackLayoutDemoPage.xaml:23`)

MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Rectangle"
"MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/XAML/VerticalStackLayoutDemoPage.xaml:23
MAUI type: Rectangle on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Rectangle] (`Views/XAML/VerticalStackLayoutDemoPage.xaml:28`)

MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Rectangle"
"MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/XAML/VerticalStackLayoutDemoPage.xaml:28
MAUI type: Rectangle on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Rectangle] (`Views/XAML/VerticalStackLayoutDemoPage.xaml:30`)

MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Rectangle"
"MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/XAML/VerticalStackLayoutDemoPage.xaml:30
MAUI type: Rectangle on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Rectangle] (`Views/XAML/VerticalStackLayoutDemoPage.xaml:32`)

MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Rectangle"
"MAUI control <Rectangle> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Views/XAML/VerticalStackLayoutDemoPage.xaml:32
MAUI type: Rectangle on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[TabbedPageDemoPage]** (`Views/XAML/TabbedPageDemoPage.xaml:2`): Page has no visual content child; emitting an empty VerticalStack.
- **[AbsoluteLayoutDemoPage]** (`Views/XAML/AbsoluteLayoutDemoPage.xaml`): No matching ViewModel found for 'AbsoluteLayoutDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[ActivityIndicatorDemoPage]** (`Views/XAML/ActivityIndicatorDemoPage.xaml`): No matching ViewModel found for 'ActivityIndicatorDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[BlazorWebViewDemoPage]** (`Views/XAML/BlazorWebViewDemoPage.xaml`): No matching ViewModel found for 'BlazorWebViewDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[BorderDemoPage]** (`Views/XAML/BorderDemoPage.xaml`): No matching ViewModel found for 'BorderDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[BoxViewDemoPage]** (`Views/XAML/BoxViewDemoPage.xaml`): No matching ViewModel found for 'BoxViewDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[ButtonDemoPage]** (`Views/XAML/ButtonDemoPage.xaml`): No matching ViewModel found for 'ButtonDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[CarouselViewDemoPage]** (`Views/XAML/CarouselViewDemoPage.xaml`): No matching ViewModel found for 'CarouselViewDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[CheckBoxPage]** (`Views/XAML/CheckBoxPage.xaml`): No matching ViewModel found for 'CheckBoxPage'. Synthesizing MVU model keys from XAML bindings.
- **[CollectionViewDemoPage]** (`Views/XAML/CollectionViewDemoPage.xaml`): No matching ViewModel found for 'CollectionViewDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[ContentPageDemoPage]** (`Views/XAML/ContentPageDemoPage.xaml`): No matching ViewModel found for 'ContentPageDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[ContentViewDemoPage]** (`Views/XAML/ContentViewDemoPage.xaml`): No matching ViewModel found for 'ContentViewDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[DatePickerDemoPage]** (`Views/XAML/DatePickerDemoPage.xaml`): No matching ViewModel found for 'DatePickerDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[EditorDemoPage]** (`Views/XAML/EditorDemoPage.xaml`): No matching ViewModel found for 'EditorDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[EllipseDemoPage]** (`Views/XAML/EllipseDemoPage.xaml`): No matching ViewModel found for 'EllipseDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[EntryDemoPage]** (`Views/XAML/EntryDemoPage.xaml`): No matching ViewModel found for 'EntryDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[FlexLayoutDemoPage]** (`Views/XAML/FlexLayoutDemoPage.xaml`): No matching ViewModel found for 'FlexLayoutDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[FlyoutPageDemoPage]** (`Views/XAML/FlyoutPageDemoPage.xaml`): No matching ViewModel found for 'FlyoutPageDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[GraphicsViewDemoPage]** (`Views/XAML/GraphicsViewDemoPage.xaml`): No matching ViewModel found for 'GraphicsViewDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[GridDemoPage]** (`Views/XAML/GridDemoPage.xaml`): No matching ViewModel found for 'GridDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[HorizontalStackLayoutDemoPage]** (`Views/XAML/HorizontalStackLayoutDemoPage.xaml`): No matching ViewModel found for 'HorizontalStackLayoutDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[ImageButtonDemoPage]** (`Views/XAML/ImageButtonDemoPage.xaml`): No matching ViewModel found for 'ImageButtonDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[ImageDemoPage]** (`Views/XAML/ImageDemoPage.xaml`): No matching ViewModel found for 'ImageDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[IndicatorViewDemoPage]** (`Views/XAML/IndicatorViewDemoPage.xaml`): No matching ViewModel found for 'IndicatorViewDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[LabelDemoPage]** (`Views/XAML/LabelDemoPage.xaml`): No matching ViewModel found for 'LabelDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[LineDemoPage]** (`Views/XAML/LineDemoPage.xaml`): No matching ViewModel found for 'LineDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[MainPage]** (`Views/XAML/MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.
- **[NavigationPageDemoPage]** (`Views/XAML/NavigationPageDemoPage.xaml`): No matching ViewModel found for 'NavigationPageDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[PathDemoPage]** (`Views/XAML/PathDemoPage.xaml`): No matching ViewModel found for 'PathDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[PickerDemoPage]** (`Views/XAML/PickerDemoPage.xaml`): No matching ViewModel found for 'PickerDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[PolygonDemoPage]** (`Views/XAML/PolygonDemoPage.xaml`): No matching ViewModel found for 'PolygonDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[PolylineDemoPage]** (`Views/XAML/PolylineDemoPage.xaml`): No matching ViewModel found for 'PolylineDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[ProgressBarDemoPage]** (`Views/XAML/ProgressBarDemoPage.xaml`): No matching ViewModel found for 'ProgressBarDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[RadioButtonDemoPage]** (`Views/XAML/RadioButtonDemoPage.xaml`): No matching ViewModel found for 'RadioButtonDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[RectangleDemoPage]** (`Views/XAML/RectangleDemoPage.xaml`): No matching ViewModel found for 'RectangleDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[RelativeLayoutDemoPage]** (`Views/XAML/RelativeLayoutDemoPage.xaml`): No matching ViewModel found for 'RelativeLayoutDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[ScrollViewDemoPage]** (`Views/XAML/ScrollViewDemoPage.xaml`): No matching ViewModel found for 'ScrollViewDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[SearchBarDemoPage]** (`Views/XAML/SearchBarDemoPage.xaml`): No matching ViewModel found for 'SearchBarDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[SliderDemoPage]** (`Views/XAML/SliderDemoPage.xaml`): No matching ViewModel found for 'SliderDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[StackLayoutDemoPage]** (`Views/XAML/StackLayoutDemoPage.xaml`): No matching ViewModel found for 'StackLayoutDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[StepperDemoPage]** (`Views/XAML/StepperDemoPage.xaml`): No matching ViewModel found for 'StepperDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[SwipeViewDemoPage]** (`Views/XAML/SwipeViewDemoPage.xaml`): No matching ViewModel found for 'SwipeViewDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[SwitchDemoPage]** (`Views/XAML/SwitchDemoPage.xaml`): No matching ViewModel found for 'SwitchDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[TabbedPageDemoPage]** (`Views/XAML/TabbedPageDemoPage.xaml`): No matching ViewModel found for 'TabbedPageDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[TimePickerDemoPage]** (`Views/XAML/TimePickerDemoPage.xaml`): No matching ViewModel found for 'TimePickerDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[VerticalStackLayoutDemoPage]** (`Views/XAML/VerticalStackLayoutDemoPage.xaml`): No matching ViewModel found for 'VerticalStackLayoutDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[WebViewDemoPage]** (`Views/XAML/WebViewDemoPage.xaml`): No matching ViewModel found for 'WebViewDemoPage'. Synthesizing MVU model keys from XAML bindings.
- **[StaticResource:drawable]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery`): Resource 'drawable' was referenced but not found in App/Resources dictionaries.
- **[StaticResource:ColorItemTemplate]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery`): Resource 'ColorItemTemplate' was referenced but not found in App/Resources dictionaries.
- **[Grid]** (`Views/XAML/AbsoluteLayoutDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/ActivityIndicatorDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/BlazorWebViewDemoPage.xaml:7`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/BorderDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/BoxViewDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/ButtonDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/CarouselViewDemoPage.xaml:9`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[CarouselView.ItemTemplate]** (`Views/XAML/CarouselViewDemoPage.xaml:18`): Custom <CarouselView.ItemTemplate> simplified to TalkDSL ListView string rows. _Suggestion: For rich row layouts, map over the collection in view:dispatch: or extend ListView._
- **[Grid]** (`Views/XAML/CheckBoxPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/CollectionViewDemoPage.xaml:9`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/CollectionViewDemoPage.xaml:30`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/CollectionViewDemoPage.xaml:31`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/ContentPageDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/ContentViewDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/DatePickerDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/EditorDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/EllipseDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/EntryDemoPage.xaml:7`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/FlexLayoutDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/FlyoutPageDemoPage.xaml:9`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/FlyoutPageDemoPage.xaml:46`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/FlyoutPageDemoPage.xaml:80`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/FlyoutPageDemoPage.xaml:92`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/GraphicsViewDemoPage.xaml:10`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/GridDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/GridDemoPage.xaml:17`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/HorizontalStackLayoutDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/ImageButtonDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/ImageDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/IndicatorViewDemoPage.xaml:9`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[CarouselView.ItemTemplate]** (`Views/XAML/IndicatorViewDemoPage.xaml:17`): Custom <CarouselView.ItemTemplate> simplified to TalkDSL ListView string rows. _Suggestion: For rich row layouts, map over the collection in view:dispatch: or extend ListView._
- **[Grid]** (`Views/XAML/LabelDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/LineDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/MainPage.xaml:15`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/MainPage.xaml:110`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/MainPage.xaml:123`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/MainPage.xaml:138`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/MainPage.xaml:49`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/MainPage.xaml:57`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/NavigationPageDemoPage.xaml:11`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/PathDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/PickerDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/PolygonDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/PolylineDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/ProgressBarDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/RadioButtonDemoPage.xaml:7`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/RectangleDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/RefreshViewDemoPage.xaml:29`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/RelativeLayoutDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/ScrollViewDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/SearchBarDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/SliderDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/StackLayoutDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/StackLayoutDemoPage.xaml:16`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/StepperDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/SwipeViewDemoPage.xaml:11`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/SwitchDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/TimePickerDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/VerticalStackLayoutDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Views/XAML/WebViewDemoPage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 19 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[FlyoutPageDemoPage]** (`Views/XAML/FlyoutPageDemoPage.xaml:2`): MAUI FlyoutPage lowered to TalkDSL Flyout (Children[0] = flyout, Children[1] = detail). IsPresented becomes #isFlyoutOpen. No FlyoutPageHandler or Microsoft.Maui dependency is emitted.
- **[RefreshViewDemoPage]** (`Views/XAML/RefreshViewDemoPage.xaml`): Paired ContentPage 'RefreshViewDemoPage' with ViewModel 'RefreshViewDemoPageViewModel' (2 state properties, 1 commands).
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery`): Loaded 47 resource value(s) and 47 style(s) for MAUI visual parity.
- **[MauiInteractionHoister]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery`): Hoisted 3 Behavior/Effect/VSM/Trigger/gesture attachment(s) into ViewModel state/commands.
- **[ActivityIndicator]** (`Views/XAML/ActivityIndicatorDemoPage.xaml:18`): MAUI <ActivityIndicator> composed as Label + opacity from IsRunning/IsVisible (no native spinner widget yet). _Suggestion: Keep busy state in update:model:; optional later: first-class ActivityIndicator/Progress host widget._
- **[CarouselView]** (`Views/XAML/CarouselViewDemoPage.xaml:18`): MAUI <CarouselView> composed as ListView (peek/snap approximated; MediaElement rows are titles until a media host exists). _Suggestion: Seed #itemSource strings in init; optional later: horizontal pager host or rich row widgets._
- **[CheckBox]** (`Views/XAML/CheckBoxPage.xaml:18`): MAUI <CheckBox> composed as Switch (IsChecked → isOn:). _Suggestion: Prefer Switch isOn:/onChange:; optional later: first-class CheckBox widget._
- **[Ellipse]** (`Views/XAML/EllipseDemoPage.xaml:18`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Ellipse]** (`Views/XAML/EllipseDemoPage.xaml:22`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[CarouselView]** (`Views/XAML/IndicatorViewDemoPage.xaml:17`): MAUI <CarouselView> composed as ListView (peek/snap approximated; MediaElement rows are titles until a media host exists). _Suggestion: Seed #itemSource strings in init; optional later: horizontal pager host or rich row widgets._
- **[Path]** (`Views/XAML/PathDemoPage.xaml:16`): MAUI <Path> → TalkDSL Path (SVG-ish data: + stroke:). _Suggestion: Host StreamGeometry.Parse; Stretch Uniform._
- **[RadioButton]** (`Views/XAML/RadioButtonDemoPage.xaml:21`): MAUI <RadioButton> → TalkDSL RadioButton (isChecked:/text:/group:/onChange:). _Suggestion: Keep exclusive selection in update:model:; fire onChange only when checked._
- **[RadioButton]** (`Views/XAML/RadioButtonDemoPage.xaml:24`): MAUI <RadioButton> → TalkDSL RadioButton (isChecked:/text:/group:/onChange:). _Suggestion: Keep exclusive selection in update:model:; fire onChange only when checked._
- **[RadioButton]** (`Views/XAML/RadioButtonDemoPage.xaml:27`): MAUI <RadioButton> → TalkDSL RadioButton (isChecked:/text:/group:/onChange:). _Suggestion: Keep exclusive selection in update:model:; fire onChange only when checked._
- **[RadioButton]** (`Views/XAML/RadioButtonDemoPage.xaml:30`): MAUI <RadioButton> → TalkDSL RadioButton (isChecked:/text:/group:/onChange:). _Suggestion: Keep exclusive selection in update:model:; fire onChange only when checked._
- **[RadioButton]** (`Views/XAML/RadioButtonDemoPage.xaml:46`): MAUI <RadioButton> → TalkDSL RadioButton (isChecked:/text:/group:/onChange:). _Suggestion: Keep exclusive selection in update:model:; fire onChange only when checked._
- **[RadioButton]** (`Views/XAML/RadioButtonDemoPage.xaml:49`): MAUI <RadioButton> → TalkDSL RadioButton (isChecked:/text:/group:/onChange:). _Suggestion: Keep exclusive selection in update:model:; fire onChange only when checked._
- **[RadioButton]** (`Views/XAML/RadioButtonDemoPage.xaml:52`): MAUI <RadioButton> → TalkDSL RadioButton (isChecked:/text:/group:/onChange:). _Suggestion: Keep exclusive selection in update:model:; fire onChange only when checked._
- **[RadioButton]** (`Views/XAML/RadioButtonDemoPage.xaml:55`): MAUI <RadioButton> → TalkDSL RadioButton (isChecked:/text:/group:/onChange:). _Suggestion: Keep exclusive selection in update:model:; fire onChange only when checked._
- **[WebView]** (`Views/XAML/WebViewDemoPage.xaml:17`): MAUI <WebView> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL`): Verified ControlGalleryApp parses cleanly and evaluates init + view:dispatch: (a VerticalStack(children: 2)).
- **[St2Native]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL`): St2Native.Cli emission wrote Swift, Kotlin, C#, and C# desktop under Generated/ControlGallery.

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
