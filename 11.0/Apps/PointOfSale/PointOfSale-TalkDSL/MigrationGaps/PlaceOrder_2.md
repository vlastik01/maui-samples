# Migration gap — PlaceOrder

- **Category:** `Other`
- **Source:** `Pages/Views/OrderCartViewModel.cs:45`
- **Message:** Complex conditional statement: `if(index < (AppData.Orders.Count - 1))             index++;         else             index = 0;`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: PlaceOrder"
"Complex conditional statement: `if(index < (AppData.Orders.Count - 1))             index++;         else             index = 0;`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: Pages/Views/OrderCartViewModel.cs:45
MAUI type: PlaceOrder on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

