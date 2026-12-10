# TalkDSL MAUI Migration Report — RpnCalculator

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/RpnCalculator/RpnCalculator`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/RpnCalculator/RpnCalculator-TalkDSL`
- **Entry MVU class:** `RpnCalculatorApp`
- **Project manifest:** `RpnCalculatorProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **1**
- State properties migrated: **5**
- Commands migrated: **7**
- Widgets mapped: **89**
- Diagnostics: **22** gap(s), **6** warning(s), **5** info
- Style catalog: **28** resource value(s), **12** style(s)
- Resources resolved: **10**, unresolved: **0**
- Interactions hoisted: **0**

## Styles & resources

- Resolved `Display`
- Resolved `DisplayTag`
- Resolved `DisplayText`
- Resolved `DisplayEntry`
- Resolved `KeyEdge`
- Resolved `ClearKey`
- Resolved `DigitKey`
- Resolved `OperatorKey`
- Resolved `OperatorKeyText`
- Resolved `EnterKey`

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/RpnCalculator/RpnCalculator-TalkDSL/MigrationGaps`

### [ClearCommand] (`RpnCalculatorViewModel.cs:19`)

Unsupported C# statement: `stack.Clear();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: ClearCommand"
"Unsupported C# statement: `stack.Clear();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:19
MAUI type: ClearCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [ClearCommand] (`RpnCalculatorViewModel.cs:21`)

Unsupported C# statement: `RefreshCanExecutes();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: ClearCommand"
"Unsupported C# statement: `RefreshCanExecutes();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:21
MAUI type: ClearCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [ClearCommand] (`RpnCalculatorViewModel.cs:22`)

Unsupported C# statement: `RefreshStackDisplay();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: ClearCommand"
"Unsupported C# statement: `RefreshStackDisplay();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:22
MAUI type: ClearCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [ClearEntryCommand] (`RpnCalculatorViewModel.cs:29`)

Unsupported C# statement: `RefreshCanExecutes();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: ClearEntryCommand"
"Unsupported C# statement: `RefreshCanExecutes();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:29
MAUI type: ClearEntryCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [BackspaceCommand] (`RpnCalculatorViewModel.cs:35`)

Unsupported C# statement: `Entry = Entry.Substring(0, Entry.Length - 1);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: BackspaceCommand"
"Unsupported C# statement: `Entry = Entry.Substring(0, Entry.Length - 1);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:35
MAUI type: BackspaceCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [BackspaceCommand] (`RpnCalculatorViewModel.cs:36`)

Complex conditional statement: `if (Entry == "")                 {                     Entry = "0";                 }`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: BackspaceCommand"
"Complex conditional statement: `if (Entry == "")                 {                     Entry = "0";                 }`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:36
MAUI type: BackspaceCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [BackspaceCommand] (`RpnCalculatorViewModel.cs:40`)

Unsupported C# statement: `RefreshCanExecutes();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: BackspaceCommand"
"Unsupported C# statement: `RefreshCanExecutes();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:40
MAUI type: BackspaceCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [DigitCommand] (`RpnCalculatorViewModel.cs:51`)

Complex conditional statement: `if (Entry.StartsWith("0") && !Entry.StartsWith("0."))                 {                     Entry...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: DigitCommand"
"Complex conditional statement: `if (Entry.StartsWith("0") && !Entry.StartsWith("0."))                 {                     Entry...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:51
MAUI type: DigitCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [DigitCommand] (`RpnCalculatorViewModel.cs:55`)

Unsupported C# statement: `RefreshCanExecutes();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: DigitCommand"
"Unsupported C# statement: `RefreshCanExecutes();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:55
MAUI type: DigitCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [EnterCommand] (`RpnCalculatorViewModel.cs:65`)

Unsupported C# statement: `stack.Push(double.Parse(Entry));`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: EnterCommand"
"Unsupported C# statement: `stack.Push(double.Parse(Entry));`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:65
MAUI type: EnterCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [EnterCommand] (`RpnCalculatorViewModel.cs:67`)

Unsupported C# statement: `RefreshStackDisplay();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: EnterCommand"
"Unsupported C# statement: `RefreshStackDisplay();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:67
MAUI type: EnterCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [EnterCommand] (`RpnCalculatorViewModel.cs:68`)

Unsupported C# statement: `RefreshCanExecutes();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: EnterCommand"
"Unsupported C# statement: `RefreshCanExecutes();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:68
MAUI type: EnterCommand on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [UnaryOperation] (`RpnCalculatorViewModel.cs:74`)

Local declaration uses unsupported C# expression: `double arg = stack.Pop();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: UnaryOperation"
"Local declaration uses unsupported C# expression: `double arg = stack.Pop();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:74
MAUI type: UnaryOperation on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [UnaryOperation] (`RpnCalculatorViewModel.cs:77`)

Unsupported C# statement kind 'SwitchStatement': `switch (op)                 {                     case "log10": result = Math.Log10(arg); break; ...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: UnaryOperation"
"Unsupported C# statement kind 'SwitchStatement': `switch (op)                 {                     case "log10": result = Math.Log10(arg); break; ...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:77
MAUI type: UnaryOperation on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [UnaryOperation] (`RpnCalculatorViewModel.cs:95`)

Unsupported C# statement: `stack.Push(result);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: UnaryOperation"
"Unsupported C# statement: `stack.Push(result);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:95
MAUI type: UnaryOperation on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [UnaryOperation] (`RpnCalculatorViewModel.cs:96`)

Unsupported C# statement: `RefreshStackDisplay();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: UnaryOperation"
"Unsupported C# statement: `RefreshStackDisplay();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:96
MAUI type: UnaryOperation on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [BinaryOperation] (`RpnCalculatorViewModel.cs:106`)

Local declaration uses unsupported C# expression: `double x = stack.Pop();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: BinaryOperation"
"Local declaration uses unsupported C# expression: `double x = stack.Pop();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:106
MAUI type: BinaryOperation on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [BinaryOperation] (`RpnCalculatorViewModel.cs:107`)

Local declaration uses unsupported C# expression: `double y = stack.Pop();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: BinaryOperation"
"Local declaration uses unsupported C# expression: `double y = stack.Pop();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:107
MAUI type: BinaryOperation on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [BinaryOperation] (`RpnCalculatorViewModel.cs:110`)

Unsupported C# statement kind 'SwitchStatement': `switch (op)                 {                     case "divide": result = y / x; break;          ...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: BinaryOperation"
"Unsupported C# statement kind 'SwitchStatement': `switch (op)                 {                     case "divide": result = y / x; break;          ...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:110
MAUI type: BinaryOperation on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [BinaryOperation] (`RpnCalculatorViewModel.cs:120`)

Unsupported C# statement: `stack.Push(result);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: BinaryOperation"
"Unsupported C# statement: `stack.Push(result);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:120
MAUI type: BinaryOperation on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [BinaryOperation] (`RpnCalculatorViewModel.cs:121`)

Unsupported C# statement: `RefreshCanExecutes();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: BinaryOperation"
"Unsupported C# statement: `RefreshCanExecutes();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:121
MAUI type: BinaryOperation on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [BinaryOperation] (`RpnCalculatorViewModel.cs:122`)

Unsupported C# statement: `RefreshStackDisplay();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: BinaryOperation"
"Unsupported C# statement: `RefreshStackDisplay();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: RpnCalculatorViewModel.cs:122
MAUI type: BinaryOperation on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[OnSizeChanged]** (`MainPage.xaml.cs`): Code-behind event handler 'OnSizeChanged' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[Grid]** (`MainPage.xaml:12`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:15`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:41`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:266`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`MainPage.xaml:292`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[PlatformFiles]** (`Platforms/`): Found 21 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[MainPage]** (`MainPage.xaml`): Paired ContentPage 'MainPage' with ViewModel 'RpnCalculatorViewModel' (1 state properties, 7 commands).
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/RpnCalculator/RpnCalculator`): Loaded 28 resource value(s) and 12 style(s) for MAUI visual parity.
- **[Grid.StackedCell]** (`MainPage.xaml:15`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/RpnCalculator/RpnCalculator-TalkDSL`): Verified RpnCalculatorApp parses cleanly and evaluates init + view:dispatch: (a VerticalStack(children: 1)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/RpnCalculator/RpnCalculator-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Apps/RpnCalculator/RpnCalculator-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
