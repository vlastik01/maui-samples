# Migration gap — NumericValidationBehavior

- **Category:** `Behavior`
- **Source:** `BehaviorsDemos/Behaviors/NumericValidationBehavior.cs`
- **Message:** `double.TryParse` sets the entry text color to red when the text is not a number.
- **Status:** Resolved — the same check colors the entry on the attached, style, and `Behavior<Entry>` pages.

## Implemented Smalltalk

This demo is not the SafeEntry 1…100 rule. Any text that `tryParseFloat` accepts stays the theme color. Anything else, including a cleared field after a change, is `#FF0000`. The field starts in the theme color before the first change, matching `TextChanged`.

```smalltalk
#numberChanged -> [
    | text n next |
    text := ((msg at: #value) == nil) ifTrue: [ '' ] ifFalse: [ (msg at: #value) asString ].
    n := text tryParseFloat.
    next := model at: #numberText putImmutable: text.
    next at: #isValid putImmutable: ((n == nil) not)
].
```

`foregroundColor:` is `#FF0000` when `#isValid` is false. The XAML page, the style page, and the attached-property page each wire `onChange:` to `#numberChanged`.
