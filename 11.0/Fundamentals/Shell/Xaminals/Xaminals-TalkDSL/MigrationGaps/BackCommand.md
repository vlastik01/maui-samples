# Migration gap — BackCommand


- **Status:** Resolved — the detail back button sends #back and returns to the animal list, the same transition as Shell.GoToAsync("..").
- **Category:** `Other`
- **Source:** `ViewModels/MonkeyDetailViewModel.cs:1`
- **Message:** Unsupported await expression: `await Shell.Current.GoToAsync("..");`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: BackCommand"
"Unsupported await expression: `await Shell.Current.GoToAsync("..");`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: ViewModels/MonkeyDetailViewModel.cs:1
MAUI type: BackCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

