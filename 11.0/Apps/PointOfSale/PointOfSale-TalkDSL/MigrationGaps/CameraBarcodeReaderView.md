# Migration gap — CameraBarcodeReaderView

- **Category:** `Other`
- **Source:** `Pages/Handheld/ScanPage.xaml:3`
- **Message:** MAUI control <CameraBarcodeReaderView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
- **Summary:** Replace with a custom View subclass or compose using built-in TalkDSL widgets.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: CameraBarcodeReaderView"
"MAUI control <CameraBarcodeReaderView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

## Host / emitter notes

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: Pages/Handheld/ScanPage.xaml:3
MAUI type: CameraBarcodeReaderView on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

