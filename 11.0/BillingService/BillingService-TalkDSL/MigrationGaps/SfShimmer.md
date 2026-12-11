# Migration gap — SfShimmer

- **Category:** Other
- **Source:** `BillingService/Views/ProductsPage.xaml:27`
- **Message:** MAUI control <SfShimmer> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
- **Status:** Resolved

## Implemented Smalltalk

While `#isLoading` is true and `#products` is empty, `view:dispatch:` shows three gray license-card placeholders. That is the shimmer custom view (icon tile, three text bars). Syncfusion's wave animation is not a Live widget. The catalog replaces the placeholders when `#catalogReady` arrives.
