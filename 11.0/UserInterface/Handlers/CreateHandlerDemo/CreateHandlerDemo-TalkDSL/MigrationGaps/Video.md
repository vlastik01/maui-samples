# Migration gap — Video

- **Category:** `Other`
- **Source:** `VideoDemos/Views/BindToVideoPlayerPage.xaml:19`
- **Message:** MAUI control <Video> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
- **Status:** Resolved — `Video new source: …` (catalog widget; HOST_PARITY: VideoPlayback, BundledResolvedGaps/Video.md).
- **Summary:** Replace with a custom View subclass or compose using built-in TalkDSL widgets.

## Suggested Smalltalk

```smalltalk
"TODO migration gap: Video"
"MAUI control <Video> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

## Host / emitter notes

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

## Agent prompt (paste into Cursor)

TalkDSL MAUI migration gap (Other).
Source: VideoDemos/Views/BindToVideoPlayerPage.xaml:19
MAUI type: Video on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.

