# TalkDSL MAUI Migration Report — PointOfSale

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/PointOfSale/src/PointOfSale`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/PointOfSale/PointOfSale-TalkDSL`
- **Entry MVU class:** `HomePageApp`
- **Project manifest:** `PointOfSaleProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **12**
- State properties migrated: **45**
- Commands migrated: **14**
- Widgets mapped: **202**
- Diagnostics: **50** gap(s), **45** warning(s), **37** info
- Style catalog: **33** resource value(s), **30** style(s)
- Resources resolved: **22**, unresolved: **1**
- Interactions hoisted: **5**

## Styles & resources

- Resolved `LargeTitle`
- Resolved `HRule`
- Resolved `DarkBorderView`
- Resolved `DarkBg2Brush`
- Resolved `DarkBg2`
- Resolved `LightBorderView`
- Resolved `DarkBg1Brush`
- Resolved `DarkBg1`
- Resolved `Title1`
- Resolved `SecondaryBrush`
- Resolved `Secondary`
- Resolved `Headline`
- Resolved `PrimaryButtonOutline`
- Resolved `Primary`
- Resolved `DarkBg1Transparent`
- Resolved `SubTitle`
- Resolved `TextSecondary`
- Resolved `SecondaryButtonOutline`
- Resolved `Subhead`
- Resolved `TertiaryBrush`
- Resolved `Tertiary`
- Resolved `PrimaryBrush`
- **Unresolved** `OptionTemplate`

## Behaviors / Effects / VSM / Triggers (hoisted to ViewModel)

- **[Gesture]** `TapGestureRecognizer` on `<Border>` → #viewAll (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/PointOfSale/src/PointOfSale/Pages/DashboardPage.xaml:139`): TapGestureRecognizer → #viewAll.
- **[Gesture]** `TapGestureRecognizer` on `<Border>` → #viewAll (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/PointOfSale/src/PointOfSale/Pages/DashboardPage.xaml:208`): TapGestureRecognizer → #viewAll.
- **[Gesture]** `TapGestureRecognizer` on `<Border>` → #viewAll (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/PointOfSale/src/PointOfSale/Pages/DashboardPage.xaml:266`): TapGestureRecognizer → #viewAll.
- **[Gesture]** `TapGestureRecognizer` on `<Grid>` → #pay (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/PointOfSale/src/PointOfSale/Pages/Handheld/PayPage.xaml:22`): TapGestureRecognizer → #pay.
- **[Gesture]** `DropGestureRecognizer` on `<OrderCartView>` → #gesture_DropGestureRecognizer (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/PointOfSale/src/PointOfSale/Pages/HomePage.xaml:185`): DropGestureRecognizer stubbed as #gesture_DropGestureRecognizer.

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/PointOfSale/PointOfSale-TalkDSL/MigrationGaps`

### [NuGet:Microcharts] (`PointOfSale.csproj`)

External NuGet package 'Microcharts' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package Microcharts — call via Cmd/Task after interop wiring."
#callMicrocharts -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'Microcharts not wired yet.'
].
```

**Host / emitter notes**

Package 'Microcharts' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "Microcharts",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: PointOfSale.csproj
MAUI type: Microcharts on <App>
Suggested message: #callMicrocharts
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NuGet:Redth.ZXing.Net.Maui] (`PointOfSale.csproj`)

External NuGet package 'Redth.ZXing.Net.Maui' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package Redth.ZXing.Net.Maui — call via Cmd/Task after interop wiring."
#callMaui -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'Redth.ZXing.Net.Maui not wired yet.'
].
```

**Host / emitter notes**

Package 'Redth.ZXing.Net.Maui' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "Redth.ZXing.Net.Maui",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: PointOfSale.csproj
MAUI type: Redth.ZXing.Net.Maui on <App>
Suggested message: #callMaui
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NuGet:SkiaSharp.Extended.UI.Maui] (`PointOfSale.csproj`)

External NuGet package 'SkiaSharp.Extended.UI.Maui' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package SkiaSharp.Extended.UI.Maui — call via Cmd/Task after interop wiring."
#callMaui -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'SkiaSharp.Extended.UI.Maui not wired yet.'
].
```

**Host / emitter notes**

Package 'SkiaSharp.Extended.UI.Maui' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "SkiaSharp.Extended.UI.Maui",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: PointOfSale.csproj
MAUI type: SkiaSharp.Extended.UI.Maui on <App>
Suggested message: #callMaui
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NuGet:Ril.BlazorSignatureCanvas] (`PointOfSale.csproj`)

External NuGet package 'Ril.BlazorSignatureCanvas' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package Ril.BlazorSignatureCanvas — call via Cmd/Task after interop wiring."
#callBlazorSignatureCanvas -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'Ril.BlazorSignatureCanvas not wired yet.'
].
```

**Host / emitter notes**

Package 'Ril.BlazorSignatureCanvas' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "Ril.BlazorSignatureCanvas",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: PointOfSale.csproj
MAUI type: Ril.BlazorSignatureCanvas on <App>
Suggested message: #callBlazorSignatureCanvas
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NuGet:Microsoft.Identity.Client] (`PointOfSale.csproj`)

External NuGet package 'Microsoft.Identity.Client' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package Microsoft.Identity.Client — call via Cmd/Task after interop wiring."
#callClient -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'Microsoft.Identity.Client not wired yet.'
].
```

**Host / emitter notes**

Package 'Microsoft.Identity.Client' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "Microsoft.Identity.Client",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: PointOfSale.csproj
MAUI type: Microsoft.Identity.Client on <App>
Suggested message: #callClient
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NuGet:MonkeyCache] (`PointOfSale.csproj`)

External NuGet package 'MonkeyCache' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package MonkeyCache — call via Cmd/Task after interop wiring."
#callMonkeyCache -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'MonkeyCache not wired yet.'
].
```

**Host / emitter notes**

Package 'MonkeyCache' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "MonkeyCache",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: PointOfSale.csproj
MAUI type: MonkeyCache on <App>
Suggested message: #callMonkeyCache
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NuGet:MonkeyCache.FileStore] (`PointOfSale.csproj`)

External NuGet package 'MonkeyCache.FileStore' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package MonkeyCache.FileStore — call via Cmd/Task after interop wiring."
#callFileStore -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'MonkeyCache.FileStore not wired yet.'
].
```

**Host / emitter notes**

Package 'MonkeyCache.FileStore' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "MonkeyCache.FileStore",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: PointOfSale.csproj
MAUI type: MonkeyCache.FileStore on <App>
Suggested message: #callFileStore
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NuGet:AlohaKit.Animations] (`PointOfSale.csproj`)

External NuGet package 'AlohaKit.Animations' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package AlohaKit.Animations — call via Cmd/Task after interop wiring."
#callAnimations -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'AlohaKit.Animations not wired yet.'
].
```

**Host / emitter notes**

Package 'AlohaKit.Animations' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "AlohaKit.Animations",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: PointOfSale.csproj
MAUI type: AlohaKit.Animations on <App>
Suggested message: #callAnimations
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NuGet:AsyncAwaitBestPractices] (`PointOfSale.csproj`)

External NuGet package 'AsyncAwaitBestPractices' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package AsyncAwaitBestPractices — call via Cmd/Task after interop wiring."
#callAsyncAwaitBestPractices -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'AsyncAwaitBestPractices not wired yet.'
].
```

**Host / emitter notes**

Package 'AsyncAwaitBestPractices' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "AsyncAwaitBestPractices",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: PointOfSale.csproj
MAUI type: AsyncAwaitBestPractices on <App>
Suggested message: #callAsyncAwaitBestPractices
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NuGet:Plugin.Maui.KeyListener] (`PointOfSale.csproj`)

External NuGet package 'Plugin.Maui.KeyListener' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package Plugin.Maui.KeyListener — call via Cmd/Task after interop wiring."
#callKeyListener -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'Plugin.Maui.KeyListener not wired yet.'
].
```

**Host / emitter notes**

Package 'Plugin.Maui.KeyListener' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "Plugin.Maui.KeyListener",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: PointOfSale.csproj
MAUI type: Plugin.Maui.KeyListener on <App>
Suggested message: #callKeyListener
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NuGet:Microsoft.AspNetCore.Components.WebView.Maui] (`PointOfSale.csproj`)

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
Source: PointOfSale.csproj
MAUI type: Microsoft.AspNetCore.Components.WebView.Maui on <App>
Suggested message: #callMaui
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Pay] (`Models/Order.cs:54`)

Local declaration uses unsupported C# expression: `var navigationParameter = new Dictionary<string, object>             {                 { "Order",...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Pay"
"Local declaration uses unsupported C# expression: `var navigationParameter = new Dictionary<string, object>             {                 { "Order",...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Models/Order.cs:54
MAUI type: Pay on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Pay] (`Models/Order.cs:58`)

Unsupported await expression: `await Shell.Current.GoToAsync($"{nameof(OrderDetailsPage)}", navigationParameter);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Pay"
"Unsupported await expression: `await Shell.Current.GoToAsync($"{nameof(OrderDetailsPage)}", navigationParameter);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Models/Order.cs:58
MAUI type: Pay on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [ViewAll] (`Pages/DashboardViewModel.cs:8`)

Unsupported await expression: `await App.Current.Windows[0].Page.DisplayAlertAsync("Not Implemented", "Wouldn't it be nice tho?"...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: ViewAll"
"Unsupported await expression: `await App.Current.Windows[0].Page.DisplayAlertAsync("Not Implemented", "Wouldn't it be nice tho?"...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/DashboardViewModel.cs:8
MAUI type: ViewAll on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Login] (`Pages/Handheld/MobileLoginViewModel.cs:9`)

Unsupported await expression: `await Shell.Current.GoToAsync("//orders");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Login"
"Unsupported await expression: `await Shell.Current.GoToAsync("//orders");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/MobileLoginViewModel.cs:9
MAUI type: Login on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Pay] (`Pages/Handheld/OrderDetailsViewModel.cs:18`)

Local declaration uses unsupported C# expression: `var navigationParameter = new Dictionary<string, object>             {                 { "Order",...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Pay"
"Local declaration uses unsupported C# expression: `var navigationParameter = new Dictionary<string, object>             {                 { "Order",...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/OrderDetailsViewModel.cs:18
MAUI type: Pay on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Pay] (`Pages/Handheld/OrderDetailsViewModel.cs:22`)

Unsupported await expression: `await Shell.Current.GoToAsync($"{nameof(TipPage)}", navigationParameter);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Pay"
"Unsupported await expression: `await Shell.Current.GoToAsync($"{nameof(TipPage)}", navigationParameter);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/OrderDetailsViewModel.cs:22
MAUI type: Pay on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [LogOut] (`Pages/Handheld/OrdersViewModel.cs:28`)

Local declaration uses unsupported C# expression: `var result = await App.Current.Windows[0].Page.DisplayAlertAsync("", "Do you want to logout?", "Y...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: LogOut"
"Local declaration uses unsupported C# expression: `var result = await App.Current.Windows[0].Page.DisplayAlertAsync("", "Do you want to logout?", "Y...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/OrdersViewModel.cs:28
MAUI type: LogOut on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [LogOut] (`Pages/Handheld/OrdersViewModel.cs:29`)

Complex conditional statement: `if (!result)             return;`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: LogOut"
"Complex conditional statement: `if (!result)             return;`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/OrdersViewModel.cs:29
MAUI type: LogOut on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [LogOut] (`Pages/Handheld/OrdersViewModel.cs:32`)

Unsupported await expression: `await Shell.Current.GoToAsync("//login");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: LogOut"
"Unsupported await expression: `await Shell.Current.GoToAsync("//login");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/OrdersViewModel.cs:32
MAUI type: LogOut on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Pay] (`Pages/Handheld/PayViewModel.cs:12`)

Local declaration uses unsupported C# expression: `var navigationParameter = new Dictionary<string, object>         {             { "Order", Order }...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Pay"
"Local declaration uses unsupported C# expression: `var navigationParameter = new Dictionary<string, object>         {             { "Order", Order }...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/PayViewModel.cs:12
MAUI type: Pay on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Pay] (`Pages/Handheld/PayViewModel.cs:16`)

Unsupported await expression: `await Shell.Current.GoToAsync($"{nameof(SignaturePage)}", navigationParameter);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Pay"
"Unsupported await expression: `await Shell.Current.GoToAsync($"{nameof(SignaturePage)}", navigationParameter);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/PayViewModel.cs:16
MAUI type: Pay on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Done] (`Pages/Handheld/ReceiptViewModel.cs:12`)

Unsupported await expression: `await Shell.Current.GoToAsync("///orders");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Done"
"Unsupported await expression: `await Shell.Current.GoToAsync("///orders");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/ReceiptViewModel.cs:12
MAUI type: Done on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Done] (`Pages/Handheld/SignatureViewModel.cs:15`)

Unsupported C# statement: `WeakReferenceMessenger.Default.Send<SaveSignatureMessage>(             new SaveSignatureMessage(O...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Done"
"Unsupported C# statement: `WeakReferenceMessenger.Default.Send<SaveSignatureMessage>(             new SaveSignatureMessage(O...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/SignatureViewModel.cs:15
MAUI type: Done on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Done] (`Pages/Handheld/SignatureViewModel.cs:19`)

Local declaration uses unsupported C# expression: `var navigationParameter = new Dictionary<string, object>         {             { "Order", Order }...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Done"
"Local declaration uses unsupported C# expression: `var navigationParameter = new Dictionary<string, object>         {             { "Order", Order }...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/SignatureViewModel.cs:19
MAUI type: Done on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Done] (`Pages/Handheld/SignatureViewModel.cs:23`)

Unsupported await expression: `await Shell.Current.GoToAsync($"{nameof(ReceiptPage)}", navigationParameter);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Done"
"Unsupported await expression: `await Shell.Current.GoToAsync($"{nameof(ReceiptPage)}", navigationParameter);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/SignatureViewModel.cs:23
MAUI type: Done on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Clear] (`Pages/Handheld/SignatureViewModel.cs:29`)

Unsupported C# statement: `WeakReferenceMessenger.Default.Send<ClearSignatureMessage>(             new ClearSignatureMessage...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Clear"
"Unsupported C# statement: `WeakReferenceMessenger.Default.Send<ClearSignatureMessage>(             new ClearSignatureMessage...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/SignatureViewModel.cs:29
MAUI type: Clear on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Clear] (`Pages/Handheld/SignatureViewModel.cs:33`)

Unsupported C# statement kind 'ReturnStatement': `return Task.CompletedTask;`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Clear"
"Unsupported C# statement kind 'ReturnStatement': `return Task.CompletedTask;`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/SignatureViewModel.cs:33
MAUI type: Clear on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Continue] (`Pages/Handheld/TipViewModel.cs:21`)

Local declaration uses unsupported C# expression: `var navigationParameter = new Dictionary<string, object>         {             { "Order", Order }...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Continue"
"Local declaration uses unsupported C# expression: `var navigationParameter = new Dictionary<string, object>         {             { "Order", Order }...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/TipViewModel.cs:21
MAUI type: Continue on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Continue] (`Pages/Handheld/TipViewModel.cs:25`)

Unsupported await expression: `await Shell.Current.GoToAsync($"{nameof(PayPage)}", navigationParameter);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Continue"
"Unsupported await expression: `await Shell.Current.GoToAsync($"{nameof(PayPage)}", navigationParameter);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/TipViewModel.cs:25
MAUI type: Continue on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Add] (`Pages/Handheld/TipViewModel.cs:31`)

Unsupported await expression: `await Shell.Current.GoToAsync($"{nameof(ScanPage)}");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Add"
"Unsupported await expression: `await Shell.Current.GoToAsync($"{nameof(ScanPage)}");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/TipViewModel.cs:31
MAUI type: Add on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Preferences] (`Pages/HomeViewModel.cs:33`)

Unsupported await expression: `await Shell.Current.GoToAsync($"{nameof(SettingsPage)}?sub=appearance");`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Preferences"
"Unsupported await expression: `await Shell.Current.GoToAsync($"{nameof(SettingsPage)}?sub=appearance");`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/HomeViewModel.cs:33
MAUI type: Preferences on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [AddProduct] (`Pages/HomeViewModel.cs:39`)

Unsupported C# statement: `WeakReferenceMessenger.Default.Send<AddProductMessage>(new AddProductMessage(true));`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: AddProduct"
"Unsupported C# statement: `WeakReferenceMessenger.Default.Send<AddProductMessage>(new AddProductMessage(true));`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/HomeViewModel.cs:39
MAUI type: AddProduct on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NotImplemented] (`Pages/SettingsViewModel.cs:18`)

Unsupported await expression: `await App.Current.Windows[0].Page.DisplayAlertAsync("Not Implemented", "Wouldn't it be nice tho?"...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: NotImplemented"
"Unsupported await expression: `await App.Current.Windows[0].Page.DisplayAlertAsync("Not Implemented", "Wouldn't it be nice tho?"...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/SettingsViewModel.cs:18
MAUI type: NotImplemented on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Cancel] (`Pages/Views/AddProductViewModel.cs:33`)

Unsupported C# statement: `WeakReferenceMessenger.Default.Send<AddProductMessage>(new AddProductMessage(false));`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Cancel"
"Unsupported C# statement: `WeakReferenceMessenger.Default.Send<AddProductMessage>(new AddProductMessage(false));`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Views/AddProductViewModel.cs:33
MAUI type: Cancel on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Cancel] (`Pages/Views/AddProductViewModel.cs:35`)

Unsupported C# statement kind 'ReturnStatement': `return Task.CompletedTask;`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Cancel"
"Unsupported C# statement kind 'ReturnStatement': `return Task.CompletedTask;`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Views/AddProductViewModel.cs:35
MAUI type: Cancel on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [ChangeImage] (`Pages/Views/AddProductViewModel.cs:41`)

Local declaration uses unsupported C# expression: `PickOptions options = new()         {             PickerTitle = "Please select a photo file"     ...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: ChangeImage"
"Local declaration uses unsupported C# expression: `PickOptions options = new()         {             PickerTitle = "Please select a photo file"     ...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Views/AddProductViewModel.cs:41
MAUI type: ChangeImage on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [ChangeImage] (`Pages/Views/AddProductViewModel.cs:46`)

Local declaration uses unsupported C# expression: `var file = await PickAndShow(options);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: ChangeImage"
"Local declaration uses unsupported C# expression: `var file = await PickAndShow(options);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Views/AddProductViewModel.cs:46
MAUI type: ChangeImage on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [ChangeImage] (`Pages/Views/AddProductViewModel.cs:47`)

Unsupported C# statement: `Item.Image = ImagePath = file.FullPath;`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: ChangeImage"
"Unsupported C# statement: `Item.Image = ImagePath = file.FullPath;`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Views/AddProductViewModel.cs:47
MAUI type: ChangeImage on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [PlaceOrder] (`Pages/Views/OrderCartViewModel.cs:44`)

Unsupported await expression: `await App.Current.Windows[0].Page.DisplayAlertAsync("Not Implemented", "Wouldn't it be cool tho?"...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: PlaceOrder"
"Unsupported await expression: `await App.Current.Windows[0].Page.DisplayAlertAsync("Not Implemented", "Wouldn't it be cool tho?"...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Views/OrderCartViewModel.cs:44
MAUI type: PlaceOrder on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [PlaceOrder] (`Pages/Views/OrderCartViewModel.cs:45`)

Complex conditional statement: `if(index < (AppData.Orders.Count - 1))             index++;         else             index = 0;`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: PlaceOrder"
"Complex conditional statement: `if(index < (AppData.Orders.Count - 1))             index++;         else             index = 0;`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Views/OrderCartViewModel.cs:45
MAUI type: PlaceOrder on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [PlaceOrder] (`Pages/Views/OrderCartViewModel.cs:49`)

Unsupported C# statement: `Order = AppData.Orders[index];`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: PlaceOrder"
"Unsupported C# statement: `Order = AppData.Orders[index];`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Views/OrderCartViewModel.cs:49
MAUI type: PlaceOrder on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [DropGestureRecognizer] (`Pages/HomePage.xaml:185`)

Gesture 'DropGestureRecognizer' on <OrderCartView> was hoisted to stub #gesture_DropGestureRecognizer.
_Map swipe/pan gestures to explicit MVU messages if needed._

**Category:** `Behavior`

**Suggested Smalltalk**

```smalltalk
"Stub for MAUI Behavior DropGestureRecognizer on <OrderCartView>."
"In view:dispatch: wire the control event, e.g.:"
"  onTap: [ dispatch value: #gesture_DropGestureRecognizer ];"
#gesture_DropGestureRecognizer -> [
    model at: #status putImmutable: 'TODO: implement DropGestureRecognizer'.
].
```

**Host / emitter notes**

Wire a widget event on <OrderCartView> (onTap:/onChange:/onSubmit:) that dispatches #gesture_DropGestureRecognizer. Ensure LiveDesktop and emitters invoke the block.

**Agent prompt**

```
TalkDSL MAUI migration gap (Behavior).
Source: /Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/PointOfSale/src/PointOfSale/Pages/HomePage.xaml:185
MAUI type: DropGestureRecognizer on <OrderCartView>
Suggested message: #gesture_DropGestureRecognizer
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [ChartView] (`Pages/DashboardPage.xaml:275`)

MAUI control <ChartView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: ChartView"
"MAUI control <ChartView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/DashboardPage.xaml:275
MAUI type: ChartView on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [SKLottieView] (`Pages/Handheld/PayPage.xaml:33`)

MAUI control <SKLottieView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: SKLottieView"
"MAUI control <SKLottieView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/PayPage.xaml:33
MAUI type: SKLottieView on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [CameraBarcodeReaderView] (`Pages/Handheld/ScanPage.xaml:3`)

MAUI control <CameraBarcodeReaderView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: CameraBarcodeReaderView"
"MAUI control <CameraBarcodeReaderView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/ScanPage.xaml:3
MAUI type: CameraBarcodeReaderView on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [BlazorWebView] (`Pages/Handheld/SignaturePage.xaml:23`)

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
Source: Pages/Handheld/SignaturePage.xaml:23
MAUI type: BlazorWebView on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [OrderCartView] (`Pages/HomePage.xaml:183`)

MAUI control <OrderCartView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: OrderCartView"
"MAUI control <OrderCartView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/HomePage.xaml:183
MAUI type: OrderCartView on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [HorizontalWrapLayout] (`Pages/HomePage.xaml:32`)

MAUI control <HorizontalWrapLayout> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: HorizontalWrapLayout"
"MAUI control <HorizontalWrapLayout> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/HomePage.xaml:32
MAUI type: HorizontalWrapLayout on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [HorizontalWrapLayout] (`Pages/SettingsPage.xaml:187`)

MAUI control <HorizontalWrapLayout> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: HorizontalWrapLayout"
"MAUI control <HorizontalWrapLayout> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: Pages/SettingsPage.xaml:187
MAUI type: HorizontalWrapLayout on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[ContentView]** (`Pages/Views/AddProductView.xaml:2`): Skipping XAML root <ContentView>; migrates ContentPage / *Page roots (not Shell/ContentView).
- **[RadioButton]** (`Pages/Views/FlyoutButtonView.xaml:2`): Skipping XAML root <RadioButton>; migrates ContentPage / *Page roots (not Shell/ContentView).
- **[ContentView]** (`Pages/Views/OrderCartView.xaml:1`): Skipping XAML root <ContentView>; migrates ContentPage / *Page roots (not Shell/ContentView).
- **[EmptyPage]** (`Pages/EmptyPage.xaml`): No matching ViewModel found for 'EmptyPage'. Synthesizing MVU model keys from XAML bindings.
- **[ScanPage]** (`Pages/Handheld/ScanPage.xaml`): No matching ViewModel found for 'ScanPage'. Synthesizing MVU model keys from XAML bindings.
- **[StaticResource:OptionTemplate]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/PointOfSale/src/PointOfSale`): Resource 'OptionTemplate' was referenced but not found in App/Resources dictionaries.
- **[Grid]** (`Pages/DashboardPage.xaml:17`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/DashboardPage.xaml:191`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/DashboardPage.xaml:197`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/DashboardPage.xaml:254`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/DashboardPage.xaml:29`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/DashboardPage.xaml:68`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/DashboardPage.xaml:86`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/DashboardPage.xaml:104`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/DashboardPage.xaml:123`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/DashboardPage.xaml:147`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/DashboardPage.xaml:156`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/DashboardPage.xaml:162`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/DashboardPage.xaml:168`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/DashboardPage.xaml:174`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/EmptyPage.xaml:11`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/EmptyPage.xaml:23`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/Handheld/MobileLoginPage.xaml:14`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/Handheld/OrderDetailsPage.xaml:14`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[CollectionView.ItemTemplate]** (`Pages/Handheld/OrderDetailsPage.xaml:21`): Custom <CollectionView.ItemTemplate> simplified to TalkDSL ListView string rows. _Suggestion: For rich row layouts, map over the collection in view:dispatch: or extend ListView._
- **[Grid]** (`Pages/Handheld/OrderDetailsPage.xaml:41`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/Handheld/OrdersPage.xaml:18`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/Handheld/OrdersPage.xaml:25`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/Handheld/PayPage.xaml:16`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/Handheld/ReceiptPage.xaml:26`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/Handheld/ScanPage.xaml:2`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/Handheld/SignaturePage.xaml:13`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/Handheld/SignaturePage.xaml:34`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/Handheld/TipPage.xaml:22`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/HomePage.xaml:26`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/HomePage.xaml:103`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/HomePage.xaml:29`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/SettingsPage.xaml:51`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/SettingsPage.xaml:69`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/SettingsPage.xaml:84`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/SettingsPage.xaml:99`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/SettingsPage.xaml:116`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/SettingsPage.xaml:131`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/SettingsPage.xaml:146`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/SettingsPage.xaml:172`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[NuGet:CommunityToolkit.Maui]** (`PointOfSale.csproj`): External NuGet package 'CommunityToolkit.Maui' is not automatically migrated. _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[PlatformFiles]** (`Platforms/`): Found 18 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[ConfigureMauiHandlers]** (`MauiProgram.cs`): Dropped ConfigureMauiHandlers. The migrated module has no Microsoft.Maui handler registrations.
- **[Save]** (`Pages/Views/AddProductViewModel.cs:23`): Local declaration uses unsupported C# expression: `ItemCategory cat = (ItemCategory)Enum.Parse(typeof(ItemCategory), Category);` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[Save]** (`Pages/Views/AddProductViewModel.cs:24`): Unsupported C# statement: `Item.Category = cat;` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[Save]** (`Pages/Views/AddProductViewModel.cs:25`): Unsupported C# statement: `AppData.Items.Add(Item);` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[Save]** (`Pages/Views/AddProductViewModel.cs:27`): Unsupported C# statement: `WeakReferenceMessenger.Default.Send<AddProductMessage>(new AddProductMessage(false));` _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[AppShell]** (`AppShell.xaml`): AppShell defines 6 ShellContent routes; multi-page Shell navigation is not automatically wired in MVP. _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[DashboardPage]** (`Pages/DashboardPage.xaml`): Paired ContentPage 'DashboardPage' with ViewModel 'DashboardViewModel' (0 state properties, 1 commands).
- **[MobileLoginPage]** (`Pages/Handheld/MobileLoginPage.xaml`): Paired ContentPage 'MobileLoginPage' with ViewModel 'MobileLoginViewModel' (0 state properties, 1 commands).
- **[OrderDetailsPage]** (`Pages/Handheld/OrderDetailsPage.xaml`): Paired ContentPage 'OrderDetailsPage' with ViewModel 'OrderDetailsViewModel' (2 state properties, 1 commands).
- **[OrdersPage]** (`Pages/Handheld/OrdersPage.xaml`): Paired ContentPage 'OrdersPage' with ViewModel 'OrdersViewModel' (5 state properties, 1 commands).
- **[PayPage]** (`Pages/Handheld/PayPage.xaml`): Paired ContentPage 'PayPage' with ViewModel 'PayViewModel' (1 state properties, 1 commands).
- **[ReceiptPage]** (`Pages/Handheld/ReceiptPage.xaml`): Paired ContentPage 'ReceiptPage' with ViewModel 'ReceiptViewModel' (1 state properties, 1 commands).
- **[SignaturePage]** (`Pages/Handheld/SignaturePage.xaml`): Paired ContentPage 'SignaturePage' with ViewModel 'SignatureViewModel' (1 state properties, 2 commands).
- **[TipPage]** (`Pages/Handheld/TipPage.xaml`): Paired ContentPage 'TipPage' with ViewModel 'TipViewModel' (2 state properties, 2 commands).
- **[HomePage]** (`Pages/HomePage.xaml`): Paired ContentPage 'HomePage' with ViewModel 'HomeViewModel' (2 state properties, 2 commands).
- **[SettingsPage]** (`Pages/SettingsPage.xaml`): Paired ContentPage 'SettingsPage' with ViewModel 'SettingsViewModel' (1 state properties, 1 commands).
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/PointOfSale/src/PointOfSale`): Loaded 33 resource value(s) and 30 style(s) for MAUI visual parity.
- **[MauiInteractionHoister]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/PointOfSale/src/PointOfSale`): Hoisted 5 Behavior/Effect/VSM/Trigger/gesture attachment(s) into ViewModel state/commands.
- **[Grid.StackedCell]** (`Pages/DashboardPage.xaml:198`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid.StackedCell]** (`Pages/DashboardPage.xaml:255`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid.StackedCell]** (`Pages/DashboardPage.xaml:124`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[RadioButton]** (`Pages/Handheld/ReceiptPage.xaml:49`): MAUI <RadioButton> → TalkDSL RadioButton (isChecked:/text:/group:/onChange:). _Suggestion: Keep exclusive selection in update:model:; fire onChange only when checked._
- **[RadioButton]** (`Pages/Handheld/ReceiptPage.xaml:61`): MAUI <RadioButton> → TalkDSL RadioButton (isChecked:/text:/group:/onChange:). _Suggestion: Keep exclusive selection in update:model:; fire onChange only when checked._
- **[RadioButton]** (`Pages/Handheld/ReceiptPage.xaml:73`): MAUI <RadioButton> → TalkDSL RadioButton (isChecked:/text:/group:/onChange:). _Suggestion: Keep exclusive selection in update:model:; fire onChange only when checked._
- **[RadioButton]** (`Pages/Handheld/ReceiptPage.xaml:85`): MAUI <RadioButton> → TalkDSL RadioButton (isChecked:/text:/group:/onChange:). _Suggestion: Keep exclusive selection in update:model:; fire onChange only when checked._
- **[Grid.StackedCell]** (`Pages/Handheld/ScanPage.xaml:3`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[RadioButton]** (`Pages/Handheld/TipPage.xaml:36`): MAUI <RadioButton> → TalkDSL RadioButton (isChecked:/text:/group:/onChange:). _Suggestion: Keep exclusive selection in update:model:; fire onChange only when checked._
- **[RadioButton]** (`Pages/Handheld/TipPage.xaml:50`): MAUI <RadioButton> → TalkDSL RadioButton (isChecked:/text:/group:/onChange:). _Suggestion: Keep exclusive selection in update:model:; fire onChange only when checked._
- **[RadioButton]** (`Pages/Handheld/TipPage.xaml:64`): MAUI <RadioButton> → TalkDSL RadioButton (isChecked:/text:/group:/onChange:). _Suggestion: Keep exclusive selection in update:model:; fire onChange only when checked._
- **[RadioButton]** (`Pages/Handheld/TipPage.xaml:78`): MAUI <RadioButton> → TalkDSL RadioButton (isChecked:/text:/group:/onChange:). _Suggestion: Keep exclusive selection in update:model:; fire onChange only when checked._
- **[RadioButton]** (`Pages/Handheld/TipPage.xaml:92`): MAUI <RadioButton> → TalkDSL RadioButton (isChecked:/text:/group:/onChange:). _Suggestion: Keep exclusive selection in update:model:; fire onChange only when checked._
- **[RadioButton]** (`Pages/Handheld/TipPage.xaml:104`): MAUI <RadioButton> → TalkDSL RadioButton (isChecked:/text:/group:/onChange:). _Suggestion: Keep exclusive selection in update:model:; fire onChange only when checked._
- **[Grid.StackedCell]** (`Pages/HomePage.xaml:104`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Grid.StackedCell]** (`Pages/SettingsPage.xaml:173`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/PointOfSale/PointOfSale-TalkDSL`): Verified HomePageApp parses cleanly and evaluates init + view:dispatch: (a VerticalStack(children: 3)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/PointOfSale/PointOfSale-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/PointOfSale/PointOfSale-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
