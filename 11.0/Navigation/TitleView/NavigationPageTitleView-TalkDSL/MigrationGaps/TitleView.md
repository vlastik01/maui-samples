# Migration gap — NavigationPage.TitleView

- **Category:** `Other`
- **Source:** `Views/TitleViewPage.xaml`, `Views/iOSExtendedTitleViewPage.xaml`, `Views/AndroidExtendedTitleViewPage.xaml`
- **Message:** Migrator emitted page stubs + a PassingData-style shell; TitleView cycling and platform-extended chrome were not wired.
- **Status:** Resolved (hand-tuned `NavigationPageTitleViewApp`).

## Implemented Smalltalk

`#route` menu / titleView / iosExtended / androidExtended. Cross-platform demo: `#titleViewIndex` 0 = Slider (XAML), `#cycleTitleView` walks 15 view kinds into the nav chrome. iOS extended: large title + search under bar. Android extended: 70-high TitleView (title + SearchBar). `#openTitleView` / `#openIosExtended` / `#openAndroidExtended` / `#returnMenu` via `NavStackChrome`.

See `Shared/NavigationPageTitleView.st`.

## Host / emitter notes

TitleView is composed in Live nav chrome (no separate TitleView widget). ActivityIndicator / TimePicker approximate with ProgressBar / Label when those controls are missing on Live.
