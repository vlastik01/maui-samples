# Migration gap — AnimalDetailView

- **Category:** `Other`
- **Source:** `Xaminals/Views/CatDetailPage.xaml:8`
- **Message:** MAUI control <AnimalDetailView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
- **Status:** Resolved

## Implemented Smalltalk

Same detail composition as `AnimalDetailView.md`. `XaminalsApp` shows Cat Details after `#selectAnimal`.

```smalltalk
#selectAnimal -> [
    | next item stack |
    item := msg at: #value.
    next := model at: #selected putImmutable: item.
    stack := next at: #stack.
    stack := (stack == nil) ifTrue: [ #( ) ] ifFalse: [ stack ].
    NavStackChrome withNav: #push model: (next at: #stack putImmutable: (stack addImmutable: (self detailKeyFor: model)))
].
```
