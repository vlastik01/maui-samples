# Migration gap — PurchaseCommand

- **Category:** Other
- **Source:** `BillingService/ViewModels/ProductsViewModel.cs`
- **Message:** Unsupported await expression: `await PurchaseProductAsync(product);`
- **Status:** Resolved

## Implemented Smalltalk

`#purchase` ignores an owned license and asks `Purchase {name} for {price}?`. Yes does not mark the license owned. Live has no Play Billing or StoreKit session, so the notice says a store-signed build and a test account are required, which is the note already on the MAUI page.
