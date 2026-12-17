# Migration gap — BackCommand

- **Category:** `Other`
- **Source:** `Xaminals/ViewModels/MonkeyDetailViewModel.cs:1`
- **Message:** Unsupported await expression: `await Shell.Current.GoToAsync("..");`
- **Status:** Resolved

## Implemented Smalltalk

```smalltalk
#back -> [
    | stack next |
    stack := model at: #stack.
    stack := (stack == nil) ifTrue: [ #( ) ] ifFalse: [ stack ].
    next := model at: #selected putImmutable: nil.
    NavStackChrome withNav: #pop model: (next at: #stack putImmutable: ((stack size) = 0 ifTrue: [ #( ) ] ifFalse: [ stack removeAtImmutable: (stack size) ]))
].
```

## Host / emitter notes

- Monkey Details uses `ImageButton source: 'back.png'`.
- Other detail pages use the `‹` label. Both dispatch `#back`.
