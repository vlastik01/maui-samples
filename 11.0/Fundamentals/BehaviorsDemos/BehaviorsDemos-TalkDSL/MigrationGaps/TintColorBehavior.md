# Migration gap — TintColorBehavior

- **Category:** `Behavior`
- **Source:** `BehaviorsDemos/Views/XAML/PlatformBehaviorPage.xaml:22`
- **Message:** `TintColorBehavior` TintColor Rose on `dotnet_bot.png`.
- **Status:** Resolved — the large image uses declarative `tintColor: '#F43F5E'` (Colors.xaml Rose). The small hint image stays untinted.

## Implemented Smalltalk

```smalltalk
Image new source: 'dotnet_bot.png'; height: 200; alignment: #center; tintColor: '#F43F5E'; yourself.
```

Windows `TintColorBehavior` does nothing; the page copy still says so. Live, the desktop emitter, Swift, and Kotlin already render `Image tintColor:` as a monochrome tint. No platform stub is required.
