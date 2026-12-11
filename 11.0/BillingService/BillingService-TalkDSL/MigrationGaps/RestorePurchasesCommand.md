# Migration gap — RestorePurchasesCommand

- **Category:** Other
- **Source:** `BillingService/ViewModels/ProductsViewModel.cs`
- **Message:** Unsupported await expression: `await RestorePurchasesAsync();`
- **Status:** Resolved

## Implemented Smalltalk

`#restorePurchases` is ignored while a load or purchase is in progress. Otherwise the list stays up and the notice says Live has no store session, so nothing was restored.
