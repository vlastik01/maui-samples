# Migration gap — NuGet:Xamarin.Android.Google.BillingClient

- **Category:** NuGet
- **Source:** `BillingService/BillingService.csproj`
- **Message:** External NuGet package 'Xamarin.Android.Google.BillingClient' is not automatically migrated.
- **Status:** Resolved

## Implemented Smalltalk

The page does not call BillingClient. Names and prices are the sample catalog in `BaseBillingService`. A real purchase stays on a store-signed Android build. Live reports that, and does not pretend a Play purchase succeeded.
