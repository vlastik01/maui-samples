# Migration gap — MultiTrigger

- **Category:** `Behavior`
- **Source:** `WorkingWithTriggers/Views/MultiTriggerXaml.xaml:80`
- **Message:** MultiTrigger on Login.
- **Summary:** Login is enabled when username and password both have text.
- **Status:** Resolved in Shared/WorkingWithTriggers.st

## Implemented Smalltalk

```smalltalk
#setUser -> [
    model at: #user putImmutable: (msg at: #value)
].
```

Login `enabled:` is true when both Entry lengths are greater than 0.
