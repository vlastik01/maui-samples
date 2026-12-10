# Migration gap — Clear

- **Category:** `Other`
- **Source:** `Pages/Handheld/SignatureViewModel.cs:29`
- **Message:** Unsupported C# statement: `WeakReferenceMessenger.Default.Send<ClearSignatureMessage>(             new ClearSignatureMessage...`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: Clear"
"Unsupported C# statement: `WeakReferenceMessenger.Default.Send<ClearSignatureMessage>(             new ClearSignatureMessage...`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/SignatureViewModel.cs:29
MAUI type: Clear on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

