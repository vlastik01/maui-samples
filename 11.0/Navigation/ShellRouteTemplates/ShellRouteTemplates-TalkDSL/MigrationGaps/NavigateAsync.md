# Migration gap — NavigateAsync

- **Category:** `Other`
- **Source:** `ViewModels/MainPageViewModel.cs`
- **Message:** Unsupported C# statement: `Shell.Current.GoToAsync(example.NavigationUri);`
- **Status:** Resolved (hand-tuned `ShellRouteTemplatesApp` absolute-URI matrix → result via `NavStackChrome`).

## Implemented Smalltalk

`#runExample` resolves the path parameter from the catalog absolute URI (same values MAUI Shell delivers), pushes `#result` with `NavStackChrome withNav: #push`, and the result page shows Actual / Expected / PASS|FAIL. `#backToMatrix` pops with `NavStackChrome withNav: #pop`.

See `Shared/ShellRouteTemplates.st` and bundled `BundledResolvedGaps/AppShell.md` (absolute routes only for this sample).

## Host / emitter notes

No live Shell router — TalkDSL simulates template delivery for the fixed RouteCatalog URIs. Push/pop chrome matches NavigationPage slide.
