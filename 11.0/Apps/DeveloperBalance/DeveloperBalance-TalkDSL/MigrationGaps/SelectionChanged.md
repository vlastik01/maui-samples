# Migration gap — SelectionChanged

- **Status:** Resolved — project tag chips send #selectionChanged and save the selection onto the project.

- **Category:** `Other`
- **Source:** `PageModels/ProjectDetailPageModel.cs:307`
- **Message:** Complex conditional statement: `if (parameter is IEnumerable<object> enumerableParameter) 		{ 			var currentSelection = enumerabl...`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: SelectionChanged"
"Complex conditional statement: `if (parameter is IEnumerable<object> enumerableParameter) 		{ 			var currentSelection = enumerabl...`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:307
MAUI type: SelectionChanged on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

