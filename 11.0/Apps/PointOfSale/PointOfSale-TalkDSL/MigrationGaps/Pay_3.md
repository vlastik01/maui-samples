# Migration gap — Pay

- **Category:** `Other`
- **Source:** `Pages/Handheld/OrderDetailsViewModel.cs:18`
- **Message:** Local declaration uses unsupported C# expression: `var navigationParameter = new Dictionary<string, object>             {                 { "Order",...`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: Pay"
"Local declaration uses unsupported C# expression: `var navigationParameter = new Dictionary<string, object>             {                 { "Order",...`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/OrderDetailsViewModel.cs:18
MAUI type: Pay on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

