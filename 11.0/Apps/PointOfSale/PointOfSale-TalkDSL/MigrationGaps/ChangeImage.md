# Migration gap — ChangeImage

- **Category:** `Other`
- **Source:** `Pages/Views/AddProductViewModel.cs:41`
- **Message:** Local declaration uses unsupported C# expression: `PickOptions options = new()         {             PickerTitle = "Please select a photo file"     ...`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: ChangeImage"
"Local declaration uses unsupported C# expression: `PickOptions options = new()         {             PickerTitle = "Please select a photo file"     ...`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: Pages/Views/AddProductViewModel.cs:41
MAUI type: ChangeImage on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

