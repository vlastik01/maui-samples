# Migration gap — TabbedPage (ItemsSource / ItemTemplate)

- **Category:** `Other`
- **Source:** `TabbedPageDemoPage.xaml`
- **Message:** TabbedPage built from `ItemsSource` + `ItemTemplate` (three monkeys); migrator emitted an empty page with no visual child.
- **Status:** Resolved (hand-tuned `TabbedPageDemoPageApp` tab bar + per-monkey ContentPage body).

## Implemented Smalltalk

Root MVU uses `#tab` (Chimpanzee / Orangutan / Tamarin). Docked bottom tab bar (`monkeyicon.png` + tint). Selected monkey drives photo (`monkey_face.png` / `orangutan.png` / `speak_no_evil_monkey.png`) and taxonomy rows. Subfamily / Tribe rows omitted when empty (same as `NonNullToBooleanConverter`). `#selectTab`.

See `Shared/TabbedPageDemo.st`.

## Host / emitter notes

Bottom tabs are a docked `HorizontalStack` (no TabBar widget yet). Fluent Emoji PNGs are copied into `Assets/`.
