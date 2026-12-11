# Migration gap — OutputAge

- **Category:** `Other`
- **Source:** `BehaviorsDemos/HomePageViewModel.cs:33`
- **Message:** `SelectedItemText = string.Format("{0} is {1} years old.", person.Name, person.Age);`
- **Status:** Resolved — selecting a person writes that sentence into `#selectedItemText`.

## Implemented Smalltalk

People match `HomePageViewModel`: Steve 21, John 37, Tom 42, Lucas 29, Tariq 39, Jane 30. The list shows names. Until a row is selected the footer reads `Nobody selected yet`.

```smalltalk
#outputAge -> [
    | name person next |
    name := (msg at: #value) asString.
    person := self personNamed: name in: (model at: #people).
    (person == nil) ifTrue: [ ^ model ].
    next := model at: #selectedName putImmutable: name.
    next at: #selectedItemText putImmutable: (name , ' is ' , ((person at: #age) asString) , ' years old.')
].
```

## Host / emitter notes

The CollectionView row is the person's name. `ListView onSelect:` dispatches that name. No converter is required.
