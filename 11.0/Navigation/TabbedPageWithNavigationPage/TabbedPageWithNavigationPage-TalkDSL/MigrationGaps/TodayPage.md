# Migration gap — TodayPage / TabbedPage shell

- **Category:** `Other`
- **Source:** `MainPage.xaml`
- **Message:** MainPage is a TabbedPage with TodayPage, NavigationPage(SchedulePage), and SettingsPage; custom page types are not built-in TalkDSL widgets in MVP.
- **Status:** Resolved (hand-tuned `TabbedPageWithNavigationPageApp` tabs + Schedule NavigationPage push/pop).

## Implemented Smalltalk

Root MVU uses `#tab` (Today / Schedule / Settings), `#scheduleRoute` (`#thisWeek` / `#upcoming`), `#notificationsOn` / `#weekNumbersOn`. Docked bottom tab bar (`today.png` / `schedule.png` / `settings.png` + tint). Schedule tab shows NavigationPage chrome + `NavStackChrome` slide; `#pushUpcoming` / `#popSchedule`. Appointment lists and Settings rows match MAUI sample data.

See `Shared/TabbedPageWithNavigationPage.st` (+ bundled `Anim.st` / `NavStackChrome.st`).

## Host / emitter notes

Bottom tabs are a docked `HorizontalStack`. Schedule push/pop uses `NavStackChrome` + `Cmd animate:` (same as PassingData).
