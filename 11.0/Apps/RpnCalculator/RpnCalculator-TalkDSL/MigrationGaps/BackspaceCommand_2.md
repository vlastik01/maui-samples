# Migration gap — BackspaceCommand

- **Status:** Resolved in Shared/RpnCalculator.st (stack commands and landscape Grid).

- **Category:** `Other`
- **Source:** `RpnCalculatorViewModel.cs:36`
- **Message:** Complex conditional statement: `if (Entry == "")                 {                     Entry = "0";                 }`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: BackspaceCommand"
"Complex conditional statement: `if (Entry == "")                 {                     Entry = "0";                 }`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:36
MAUI type: BackspaceCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

