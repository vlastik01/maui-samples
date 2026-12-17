# Migration gap — Trigger

- **Category:** `Behavior`
- **Source:** `WorkingWithTriggers/Views/PropertyTriggerXaml.xaml:40`
- **Message:** Trigger on `<Entry>` IsFocused.
- **Summary:** Focused Entry background is amber `#F59E0B`.
- **Status:** Resolved in Shared/WorkingWithTriggers.st

## Implemented Smalltalk

```smalltalk
#focusName -> [
    model at: #focusedKey putImmutable: 'name'
].
#blurFocus -> [
    model at: #focusedKey putImmutable: ''
].
```
