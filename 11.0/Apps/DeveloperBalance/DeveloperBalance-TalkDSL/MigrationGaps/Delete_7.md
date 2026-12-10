# Migration gap — Delete

- **Status:** Resolved — Live DeveloperBalanceApp in Shared/DeveloperBalance.st (in-memory seed, flyout, dashboard, projects, tasks, meta).

- **Category:** `Other`
- **Source:** `PageModels/TaskDetailPageModel.cs:167`
- **Message:** Complex conditional statement: `if (_task.ID > 0) 			await _taskRepository.DeleteItemAsync(_task);`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: Delete"
"Complex conditional statement: `if (_task.ID > 0) 			await _taskRepository.DeleteItemAsync(_task);`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: PageModels/TaskDetailPageModel.cs:167
MAUI type: Delete on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

