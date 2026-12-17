# Migration gap — Trigger

- **Category:** `Behavior`
- **Source:** `WorkingWithTriggers/Views/PropertyTriggerXaml.xaml` (+ EnterExit fade sibling)
- **Message:** Trigger on Entry.IsFocused.
- **Status:** Resolved — host `focusBackgroundColor:` (Property); fade uses `animateOnFocus:` / `animateOnBlur:`.

## Implemented Smalltalk

```smalltalk
TextField new
    backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
    focusBackgroundColor: '#F59E0B';
    focusForegroundColor: '#17151F';
    focusPlaceholderColor: '#3F3B4D';
    yourself
```
