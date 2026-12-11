# TalkDSL MAUI Migration Report — SimpleChatClient

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/AI/ChatClient/`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/AI/ChatClient/ChatClient-TalkDSL`
- **Entry MVU class:** `SimpleChatClientApp`
- **Project manifest:** `SimpleChatClientProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **1**
- State properties migrated: **6**
- Commands migrated: **2**
- Widgets mapped: **22**
- Diagnostics: **13** gap(s), **8** warning(s), **7** info
- Style catalog: **67** resource value(s), **76** style(s)
- Resources resolved: **13**, unresolved: **1**
- Interactions hoisted: **3**

## Styles & resources

- Resolved `ChatMaxWidth`
- Resolved `Avatar`
- Resolved `ChatTitle`
- Resolved `StatusDot`
- Resolved `Green`
- Resolved `Amber`
- Resolved `ChatSubtitle`
- Resolved `HeaderDivider`
- Resolved `SetupBanner`
- Resolved `SetupBannerText`
- Resolved `Composer`
- Resolved `SendButton`
- Resolved `ComposerCaption`
- **Unresolved** `MessageTemplateSelector`

## Behaviors / Effects / VSM / Triggers (hoisted to ViewModel)

- **[Trigger]** `DataTrigger` on `<Ellipse>` → #isConfiguredTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/AI/ChatClient/src/MainPage.xaml:125`): DataTrigger on IsConfigured==False → #isConfiguredTrigger / view match.
- **[Trigger]** `DataTrigger` on `<Label>` → #isConfiguredTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/AI/ChatClient/src/MainPage.xaml:136`): DataTrigger on IsConfigured==False → #isConfiguredTrigger / view match.
- **[Trigger]** `DataTrigger` on `<Border>` → #isConfiguredTrigger (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/AI/ChatClient/src/MainPage.xaml:156`): DataTrigger on IsConfigured==False → #isConfiguredTrigger / view match.

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/AI/ChatClient/ChatClient-TalkDSL/MigrationGaps`

### [NuGet:Azure.AI.OpenAI] (`src/SimpleChatClient.csproj`)

External NuGet package 'Azure.AI.OpenAI' is not automatically migrated.
_Expose needed APIs via talkdsl.interop.json / CSharpNativeAotLib or port to TalkDSL._

**Category:** `NuGet`

**Suggested Smalltalk**

```smalltalk
"External package Azure.AI.OpenAI — call via Cmd/Task after interop wiring."
#callOpenAI -> [
    "TODO: dispatch after native/interop returns"
    model at: #status putImmutable: 'Azure.AI.OpenAI not wired yet.'
].
```

**Host / emitter notes**

Package 'Azure.AI.OpenAI' is not migrated. Port needed APIs into talkdsl.interop.json / CSharpNativeAotLib, then call them from update: via Cmd/Task.

**Interop / Platforms sketch**

```
{
  "nativeLibraries": [
    {
      "id": "Azure.AI.OpenAI",
      "note": "Expose only the APIs this app needs via CSharpNativeAotLib or Platforms/*.st"
    }
  ]
}
```

**Agent prompt**

```
TalkDSL MAUI migration gap (NuGet).
Source: src/SimpleChatClient.csproj
MAUI type: Azure.AI.OpenAI on <App>
Suggested message: #callOpenAI
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Send] (`src/ViewModels/ChatViewModel.cs:32`)

Local declaration uses unsupported C# expression: `var text = InputText?.Trim();`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Send"
"Local declaration uses unsupported C# expression: `var text = InputText?.Trim();`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/ViewModels/ChatViewModel.cs:32
MAUI type: Send on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Send] (`src/ViewModels/ChatViewModel.cs:33`)

Complex conditional statement: `if (string.IsNullOrEmpty(text)) return;`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Send"
"Complex conditional statement: `if (string.IsNullOrEmpty(text)) return;`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/ViewModels/ChatViewModel.cs:33
MAUI type: Send on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Send] (`src/ViewModels/ChatViewModel.cs:35`)

Unsupported C# statement: `Messages.Add(new UiChatMessage { From = Sender.User, Text = text });`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Send"
"Unsupported C# statement: `Messages.Add(new UiChatMessage { From = Sender.User, Text = text });`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/ViewModels/ChatViewModel.cs:35
MAUI type: Send on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Send] (`src/ViewModels/ChatViewModel.cs:41`)

Local declaration uses unsupported C# expression: `var placeholder = new UiChatMessage { From = Sender.Assistant, Text = "..." };`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Send"
"Local declaration uses unsupported C# expression: `var placeholder = new UiChatMessage { From = Sender.Assistant, Text = "..." };`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/ViewModels/ChatViewModel.cs:41
MAUI type: Send on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Send] (`src/ViewModels/ChatViewModel.cs:42`)

Unsupported C# statement: `Messages.Add(placeholder);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Send"
"Unsupported C# statement: `Messages.Add(placeholder);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/ViewModels/ChatViewModel.cs:42
MAUI type: Send on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Send] (`src/ViewModels/ChatViewModel.cs:43`)

Local declaration uses unsupported C# expression: `var placeholderIndex = Messages.IndexOf(placeholder);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Send"
"Local declaration uses unsupported C# expression: `var placeholderIndex = Messages.IndexOf(placeholder);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/ViewModels/ChatViewModel.cs:43
MAUI type: Send on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Send] (`src/ViewModels/ChatViewModel.cs:48`)

Complex conditional statement: `if (_chatClient is null)                 throw new InvalidOperationException("No chat client is c...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Send"
"Complex conditional statement: `if (_chatClient is null)                 throw new InvalidOperationException("No chat client is c...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/ViewModels/ChatViewModel.cs:48
MAUI type: Send on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Send] (`src/ViewModels/ChatViewModel.cs:51`)

Local declaration uses unsupported C# expression: `var response = await _chatClient.GetResponseAsync(text);`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Send"
"Local declaration uses unsupported C# expression: `var response = await _chatClient.GetResponseAsync(text);`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/ViewModels/ChatViewModel.cs:51
MAUI type: Send on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Send] (`src/ViewModels/ChatViewModel.cs:52`)

Local declaration uses unsupported C# expression: `var reply = string.IsNullOrWhiteSpace(response.Text) ? "(no response)" : response.Text;`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Send"
"Local declaration uses unsupported C# expression: `var reply = string.IsNullOrWhiteSpace(response.Text) ? "(no response)" : response.Text;`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/ViewModels/ChatViewModel.cs:52
MAUI type: Send on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [Send] (`src/ViewModels/ChatViewModel.cs:53`)

Complex conditional statement: `if (placeholderIndex >= 0 && placeholderIndex < Messages.Count)             {                 Mes...`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: Send"
"Complex conditional statement: `if (placeholderIndex >= 0 && placeholderIndex < Messages.Count)             {                 Mes...`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/ViewModels/ChatViewModel.cs:53
MAUI type: Send on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [SendPrompt] (`src/ViewModels/ChatViewModel.cs:80`)

Complex conditional statement: `if (string.IsNullOrWhiteSpace(prompt))             return;`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: SendPrompt"
"Complex conditional statement: `if (string.IsNullOrWhiteSpace(prompt))             return;`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/ViewModels/ChatViewModel.cs:80
MAUI type: SendPrompt on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

### [SendPrompt] (`src/ViewModels/ChatViewModel.cs:84`)

Complex conditional statement: `if (CanSend())         {             await Send();         }`
_Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: SendPrompt"
"Complex conditional statement: `if (CanSend())         {             await Send();         }`"
^ model
```

**Host / emitter notes**

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: src/ViewModels/ChatViewModel.cs:84
MAUI type: SendPrompt on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[OnCompleted]** (`src/MainPage.xaml.cs`): Code-behind event handler 'OnCompleted' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[OnTextChanged]** (`src/MainPage.xaml.cs`): Code-behind event handler 'OnTextChanged' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[StaticResource:MessageTemplateSelector]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/AI/ChatClient/`): Resource 'MessageTemplateSelector' was referenced but not found in App/Resources dictionaries.
- **[Grid]** (`src/MainPage.xaml:101`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`src/MainPage.xaml:104`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`src/MainPage.xaml:163`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`src/MainPage.xaml:341`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`src/MainPage.xaml:347`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[MainPage]** (`src/MainPage.xaml`): Paired ContentPage 'MainPage' with ViewModel 'ChatViewModel' (2 state properties, 2 commands).
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/AI/ChatClient/`): Loaded 67 resource value(s) and 76 style(s) for MAUI visual parity.
- **[MauiInteractionHoister]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/AI/ChatClient/`): Hoisted 3 Behavior/Effect/VSM/Trigger/gesture attachment(s) into ViewModel state/commands.
- **[Ellipse]** (`src/MainPage.xaml:123`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Border.IsVisible]** (`src/MainPage.xaml:152`): IsVisible=False mapped to opacity: 0 (layout space may still be reserved).
- **[Grid.StackedCell]** (`src/MainPage.xaml:336`): MAUI same-cell Labels/BoxView → Overlay (history + result + rule kept). _Suggestion: Calculator display row uses alignment: #end inside the Overlay._
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/AI/ChatClient/ChatClient-TalkDSL`): Verified SimpleChatClientApp parses cleanly and evaluates init + view:dispatch: (a VerticalStack(children: 5)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/AI/ChatClient/ChatClient-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/AI/ChatClient/ChatClient-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
