# Migration gap — CleanTasks

- **Status:** Resolved — Live DeveloperBalanceApp in Shared/DeveloperBalance.st (in-memory seed, flyout, dashboard, projects, tasks, meta).

- **Category:** `Other`
- **Source:** `PageModels/ProjectDetailPageModel.cs:292`
- **Message:** Local declaration uses unsupported C# expression: `var completedTasks = Tasks.Where(t => t.IsCompleted).ToArray();`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: CleanTasks"
"Local declaration uses unsupported C# expression: `var completedTasks = Tasks.Where(t => t.IsCompleted).ToArray();`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectDetailPageModel.cs:292
MAUI type: CleanTasks on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

