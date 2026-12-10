# Migration gap — SaveTags

- **Status:** Resolved — Live DeveloperBalanceApp in Shared/DeveloperBalance.st (in-memory seed, flyout, dashboard, projects, tasks, meta).

- **Category:** `Other`
- **Source:** `PageModels/ManageMetaPageModel.cs:75`
- **Message:** Unsupported C# statement kind 'ForEachStatement': `foreach (var tag in Tags) 		{ 			await _tagRepository.SaveItemAsync(tag); 		}`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: SaveTags"
"Unsupported C# statement kind 'ForEachStatement': `foreach (var tag in Tags) 		{ 			await _tagRepository.SaveItemAsync(tag); 		}`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: PageModels/ManageMetaPageModel.cs:75
MAUI type: SaveTags on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

