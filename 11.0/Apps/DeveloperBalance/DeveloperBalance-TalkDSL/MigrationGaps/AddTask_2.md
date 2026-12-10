# Migration gap — AddTask

- **Status:** Resolved — Live DeveloperBalanceApp in Shared/DeveloperBalance.st (in-memory seed, flyout, dashboard, projects, tasks, meta).

- **Category:** `HandlerOrControl`
- **Source:** `PageModels/ProjectDetailPageModel.cs:228`
- **Message:** Complex conditional statement: `if (_project is null) 		{ 			_errorHandler.HandleError( 				new Exception("Project is null. Canno...`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"Unmapped MAUI control/handler 'AddTask' → declare a widget kind and host case."
add: (AddTask new
    "TODO: map MAUI bindable properties to TalkDSL cascades"
    yourself);
```

## Host / emitter notes

Add a "AddTask" branch in LiveDesktop BuildControl and in KotlinAndroid/Swift/CSharpDesktop emitters. Map props from the MAUI Handler / control; wire events to onTap:/onChange: blocks.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (HandlerOrControl).
Source: PageModels/ProjectDetailPageModel.cs:228
MAUI type: AddTask on <AddTask>
Suggested message: #customControl
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

