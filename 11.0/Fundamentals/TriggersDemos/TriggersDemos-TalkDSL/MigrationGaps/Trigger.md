# Migration gap — Trigger

- **Category:** `Behavior`
- **Source:** `WorkingWithTriggers/Views/EnterExitActionXaml.xaml:62`
- **Message:** Trigger on `<Entry>` — fade enter/exit.
- **Summary:** FadeTriggerAction plays on focus enter and exit.
- **Status:** Resolved in Shared/WorkingWithTriggers.st

## Implemented Smalltalk

```smalltalk
#setJobTitle -> [
    model at: #jobTitle putImmutable: (msg at: #value)
].
```

Fields use `animateOnFocus:` / `animateOnBlur:` colorTo pink `#FF00FF` and white over 1000ms Linear.
