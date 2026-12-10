# Migration gap — ClearEntryCommand

- **Status:** Resolved in Shared/RpnCalculator.st (stack commands and landscape Grid).

- **Category:** `Other`
- **Source:** `RpnCalculatorViewModel.cs:29`
- **Message:** Unsupported C# statement: `RefreshCanExecutes();`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: ClearEntryCommand"
"Unsupported C# statement: `RefreshCanExecutes();`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:29
MAUI type: ClearEntryCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

