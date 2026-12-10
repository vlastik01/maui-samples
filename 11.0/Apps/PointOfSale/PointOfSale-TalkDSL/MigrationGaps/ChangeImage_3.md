# Migration gap — ChangeImage

- **Category:** `Other`
- **Source:** `Pages/Views/AddProductViewModel.cs:47`
- **Message:** Unsupported C# statement: `Item.Image = ImagePath = file.FullPath;`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: ChangeImage"
"Unsupported C# statement: `Item.Image = ImagePath = file.FullPath;`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: Pages/Views/AddProductViewModel.cs:47
MAUI type: ChangeImage on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

