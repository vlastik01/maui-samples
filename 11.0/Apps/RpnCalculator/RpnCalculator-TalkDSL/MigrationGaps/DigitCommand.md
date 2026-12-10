# Migration gap — DigitCommand

- **Status:** Resolved in Shared/RpnCalculator.st (stack commands and landscape Grid).

- **Category:** `Other`
- **Source:** `RpnCalculatorViewModel.cs:51`
- **Message:** Complex conditional statement: `if (Entry.StartsWith("0") && !Entry.StartsWith("0."))                 {                     Entry...`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: DigitCommand"
"Complex conditional statement: `if (Entry.StartsWith("0") && !Entry.StartsWith("0."))                 {                     Entry...`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:51
MAUI type: DigitCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

