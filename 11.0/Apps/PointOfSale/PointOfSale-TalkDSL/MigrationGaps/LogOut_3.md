# Migration gap — LogOut

- **Category:** `Other`
- **Source:** `Pages/Handheld/OrdersViewModel.cs:32`
- **Message:** Unsupported await expression: `await Shell.Current.GoToAsync("//login");`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: LogOut"
"Unsupported await expression: `await Shell.Current.GoToAsync("//login");`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/OrdersViewModel.cs:32
MAUI type: LogOut on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

