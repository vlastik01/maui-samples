# Migration gap — NavigationStackView

- **Category:** `Other`
- **Source:** `Xaml/Page1Xaml.xaml:21`
- **Status:** Resolved
- **Message:** MAUI control <NavigationStackView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.

## Implemented Smalltalk

`Page1XamlApp` keeps the navigation stack in `#stack`. `stackCard:` draws the same card as `NavigationStackView`: top page first, position from the root, current row tinted, count in the header. `InsertPageBefore` and `RemovePage` update that list, so the card changes without a separate control.

```smalltalk
Page1XamlApp >> stackCard: model [
    | stack n rows |
    stack := model at: #stack.
    n := stack size.
    rows := VerticalStack new spacing: 4; yourself.
    (n >= 1) ifTrue: [ rows add: (self stackRowStack: stack index: n) ].
    (n >= 2) ifTrue: [ rows add: (self stackRowStack: stack index: (n - 1)) ].
    ^ Card new
        padding: '16,14';
        cornerRadius: 18;
        add: rows;
        yourself
]
```
