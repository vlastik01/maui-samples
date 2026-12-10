# Migration gap — AddProduct

- **Category:** `Other`
- **Source:** `Pages/HomeViewModel.cs:39`
- **Message:** Unsupported C# statement: `WeakReferenceMessenger.Default.Send<AddProductMessage>(new AddProductMessage(true));`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: AddProduct"
"Unsupported C# statement: `WeakReferenceMessenger.Default.Send<AddProductMessage>(new AddProductMessage(true));`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: Pages/HomeViewModel.cs:39
MAUI type: AddProduct on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

