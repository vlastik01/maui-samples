# Migration gap — LoadProductsCommand

- **Category:** Other
- **Source:** `BillingService/ViewModels/ProductsViewModel.cs`
- **Message:** Unsupported await expression: `await LoadProductsAsync();`
- **Status:** Resolved

## Implemented Smalltalk

`init` starts loading and waits 2 seconds, matching the view model's delay before the first catalog fetch. `#catalogReady` fills the three sample licenses from `BaseBillingService`. Team License starts owned. `#loadProducts` clears the list and runs that wait again (the empty-state Refresh button).
