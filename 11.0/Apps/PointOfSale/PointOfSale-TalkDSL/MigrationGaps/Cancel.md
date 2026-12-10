# Migration gap — Cancel

- **Category:** `Other`
- **Source:** `Pages/Views/AddProductViewModel.cs:33`
- **Message:** Unsupported C# statement: `WeakReferenceMessenger.Default.Send<AddProductMessage>(new AddProductMessage(false));`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: Cancel"
"Unsupported C# statement: `WeakReferenceMessenger.Default.Send<AddProductMessage>(new AddProductMessage(false));`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: Pages/Views/AddProductViewModel.cs:33
MAUI type: Cancel on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

