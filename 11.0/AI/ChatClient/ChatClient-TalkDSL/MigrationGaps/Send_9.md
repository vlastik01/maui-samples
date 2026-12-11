# Migration gap — Send

- **Category:** Behavior
- **Source:** `src/ViewModels/ChatViewModel.cs:52`
- **Message:** Local declaration uses unsupported C# expression: `var reply = string.IsNullOrWhiteSpace(response.Text) ? "(no response)" : response.Text;`
- **Status:** Resolved

## Implemented Smalltalk

`Shared/SimpleChatClient.st`

- `#send` trims the composer text, ignores a blank line, appends the user bubble and a `...` placeholder, then clears the field.
- When Azure is not configured (missing `AZURE_OPENAI_ENDPOINT` / `AZURE_OPENAI_API_KEY`, or the host is not Mac or Windows), the placeholder becomes the same error the MAUI view model throws.
- When it is configured, `#send` returns `model withCmd:` on `Http post:headers:body:` to `{endpoint}/openai/deployments/{model}/chat/completions`. `#chatReply` reads the `content` field. `#chatFailed` shows `Error: ...`.
- `#sendPrompt` trims the suggestion and runs `#send`.
- The page shows the header, amber/green status, setup banner, empty-state suggestions, message bubbles, and the composer. The status dot is a round `Card` (no Ellipse widget).

The Azure.AI.OpenAI package is not referenced. The page only needed one chat completion, which is the POST above.
