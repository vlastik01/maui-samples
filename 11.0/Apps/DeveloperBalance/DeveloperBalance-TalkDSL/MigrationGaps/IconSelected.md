# Migration gap — IconSelected

- **Status:** Resolved — project form icon row sends #iconSelected and shows the selected underline.

- **Category:** `Other`
- **Source:** `PageModels/ProjectDetailPageModel.cs:286`
- **Message:** Unsupported C# statement: `SemanticScreenReader.Announce($"{icon.Description} selected");`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: IconSelected"
"Unsupported C# statement: `SemanticScreenReader.Announce($"{icon.Description} selected");`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:286
MAUI type: IconSelected on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

