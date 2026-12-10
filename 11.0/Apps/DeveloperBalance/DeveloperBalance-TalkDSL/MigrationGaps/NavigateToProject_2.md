# Migration gap — NavigateToProject

- **Status:** Resolved — Live DeveloperBalanceApp in Shared/DeveloperBalance.st (in-memory seed, flyout, dashboard, projects, tasks, meta).

- **Category:** `Other`
- **Source:** `PageModels/ProjectListPageModel.cs:1`
- **Message:** Unsupported C# statement: `project is null ? null : Shell.Current.GoToAsync($"project?id={project.ID}");`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: NavigateToProject"
"Unsupported C# statement: `project is null ? null : Shell.Current.GoToAsync($"project?id={project.ID}");`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: PageModels/ProjectListPageModel.cs:1
MAUI type: NavigateToProject on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

