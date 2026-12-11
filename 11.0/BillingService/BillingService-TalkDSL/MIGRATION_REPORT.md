# TalkDSL MAUI Migration Report — BillingService

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/BillingService/`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/BillingService/BillingService-TalkDSL`
- **Entry MVU class:** `ProductsPageApp`
- **Project manifest:** `BillingServiceProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **1**
- State properties migrated: **4**
- Commands migrated: **3**
- Widgets mapped: **6**
- Diagnostics: **6** gap(s), **1** warning(s), **4** info
- Style catalog: **52** resource value(s), **52** style(s)
- Resources resolved: **6**, unresolved: **0**
- Interactions hoisted: **1**

## Styles & resources

- Resolved `DemoLayout`
- Resolved `DemoHeader`
- Resolved `Eyebrow`
- Resolved `Title1`
- Resolved `Lead`
- Resolved `TonalButton`

## Behaviors / Effects / VSM / Triggers (hoisted to ViewModel)

- **[Trigger]** `IsEnabled` on `<Button>` → #isLoading (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/BillingService/BillingService/Views/ProductsPage.xaml:250`): IsEnabled binding → model #isLoading.

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/BillingService/BillingService-TalkDSL/MigrationGaps`

### [NuGet:Syncfusion.Maui.Toolkit] (`BillingService/BillingService.csproj`)

External NuGet package 'Syncfusion.Maui.Toolkit' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package Syncfusion.Maui.Toolkit — call via Cmd/Task after interop wiring."
#callToolkit -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'Syncfusion.Maui.Toolkit not wired yet.'
].
```

**Host / emitter notes**

Package 'Syncfusion.Maui.Toolkit' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "Syncfusion.Maui.Toolkit",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: BillingService/BillingService.csproj
MAUI type: Syncfusion.Maui.Toolkit on <App>
Suggested message: #callToolkit
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [NuGet:Xamarin.Android.Google.BillingClient] (`BillingService/BillingService.csproj`)

External NuGet package 'Xamarin.Android.Google.BillingClient' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package Xamarin.Android.Google.BillingClient — call via Cmd/Task after interop wiring."
#callBillingClient -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'Xamarin.Android.Google.BillingClient not wired yet.'
].
```

**Host / emitter notes**

Package 'Xamarin.Android.Google.BillingClient' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "Xamarin.Android.Google.BillingClient",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: BillingService/BillingService.csproj
MAUI type: Xamarin.Android.Google.BillingClient on <App>
Suggested message: #callBillingClient
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [RestorePurchasesCommand] (`BillingService/ViewModels/ProductsViewModel.cs:1`)

Unsupported await expression: `await RestorePurchasesAsync();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: RestorePurchasesCommand"
"Unsupported await expression: `await RestorePurchasesAsync();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: BillingService/ViewModels/ProductsViewModel.cs:1
MAUI type: RestorePurchasesCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [LoadProductsCommand] (`BillingService/ViewModels/ProductsViewModel.cs:1`)

Unsupported await expression: `await LoadProductsAsync();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: LoadProductsCommand"
"Unsupported await expression: `await LoadProductsAsync();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: BillingService/ViewModels/ProductsViewModel.cs:1
MAUI type: LoadProductsCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [PurchaseCommand] (`BillingService/ViewModels/ProductsViewModel.cs:1`)

Unsupported await expression: `await PurchaseProductAsync(product);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: PurchaseCommand"
"Unsupported await expression: `await PurchaseProductAsync(product);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: BillingService/ViewModels/ProductsViewModel.cs:1
MAUI type: PurchaseCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [SfShimmer] (`BillingService/Views/ProductsPage.xaml:27`)

MAUI control <SfShimmer> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: SfShimmer"
"MAUI control <SfShimmer> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: BillingService/Views/ProductsPage.xaml:27
MAUI type: SfShimmer on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[Grid]** (`BillingService/Views/ProductsPage.xaml:12`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[ProductsPage]** (`BillingService/Views/ProductsPage.xaml`): Paired ContentPage 'ProductsPage' with ViewModel 'ProductsViewModel' (2 state properties, 3 commands).
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/BillingService/`): Loaded 52 resource value(s) and 52 style(s) for MAUI visual parity.
- **[MauiInteractionHoister]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/BillingService/`): Hoisted 1 Behavior/Effect/VSM/Trigger/gesture attachment(s) into ViewModel state/commands.
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/BillingService/BillingService-TalkDSL`): Verified ProductsPageApp parses cleanly and evaluates init + view:dispatch: (a VerticalStack(children: 3)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/BillingService/BillingService-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/BillingService/BillingService-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
