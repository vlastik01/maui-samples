# Migration gap — MultiTrigger

- **Category:** `Behavior`
- **Source:** `WorkingWithTriggers/Views/MultiTriggerXaml.xaml:40`
- **Message:** MultiTrigger on Save.
- **Summary:** Save is enabled when email or phone has text.
- **Status:** Resolved in Shared/WorkingWithTriggers.st

## Implemented Smalltalk

```smalltalk
#setEmail -> [
    model at: #email putImmutable: (msg at: #value)
].
```

Save `enabled:` is true when either Entry length is greater than 0.
