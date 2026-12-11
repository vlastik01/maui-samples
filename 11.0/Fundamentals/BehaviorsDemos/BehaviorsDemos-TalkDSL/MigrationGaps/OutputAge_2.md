# Migration gap — OutputAge

- **Category:** `Other`
- **Source:** `BehaviorsDemos/HomePageViewModel.cs:34`
- **Message:** `OnPropertyChanged(nameof(SelectedItemText));`
- **Status:** Resolved — the footer label reads `#selectedItemText` on the next view, so a property-changed notification is not a Live feature.

## Implemented Smalltalk

`#outputAge` stores the sentence with `at:putImmutable:`. `view:dispatch:` shows that string, or `Nobody selected yet` when it is still empty. See `OutputAge.md`.
