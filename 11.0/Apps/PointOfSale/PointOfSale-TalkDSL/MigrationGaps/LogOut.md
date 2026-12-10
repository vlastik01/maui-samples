# Migration gap — LogOut

- **Category:** `Other`
- **Source:** `Pages/Handheld/OrdersViewModel.cs:28`
- **Message:** Local declaration uses unsupported C# expression: `var result = await App.Current.Windows[0].Page.DisplayAlertAsync("", "Do you want to logout?", "Y...`
- **Summary:** Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: LogOut"
"Local declaration uses unsupported C# expression: `var result = await App.Current.Windows[0].Page.DisplayAlertAsync("", "Do you want to logout?", "Y...`"
^ model
```

## Host / emitter notes

Implement this transition manually in update:model: or wire a native service via talkdsl.interop.json.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/OrdersViewModel.cs:28
MAUI type: LogOut on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

