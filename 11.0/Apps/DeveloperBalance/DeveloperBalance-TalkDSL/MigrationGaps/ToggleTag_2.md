# Migration gap — ToggleTag

- **Status:** Resolved — #toggleTag flips the same project tag selection.

- **Category:** `Other`
- **Source:** `PageModels/ProjectDetailPageModel.cs:267`
- **Message:** Complex conditional statement: `if (!_project.IsNullOrNew()) 		{ 			if (tag.IsSelected) 			{ 				await _tagRepository.SaveItemAsy...`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: ToggleTag"
"Complex conditional statement: `if (!_project.IsNullOrNew()) 		{ 			if (tag.IsSelected) 			{ 				await _tagRepository.SaveItemAsy...`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:267
MAUI type: ToggleTag on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

