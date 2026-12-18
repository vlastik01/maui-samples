# Migration gap — PositionSlider

- **Category:** `Other`
- **Source:** `VideoDemos/Views/CustomPositionBarPage.xaml:103`
- **Message:** MAUI control <PositionSlider> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
- **Status:** Resolved — `MauiVideoHoister` maps a view bound to the Video's `Duration` + `Position` to a seek `Slider`; the Video reports `onPositionChanged:` / `onDurationChanged:` and takes `seekTo:` (HOST_PARITY: VideoTransport, BundledResolvedGaps/Video.md, contract `VideoTransport`). A fresh migrate no longer writes this gap.

## Implemented Smalltalk

```smalltalk
"view"
Slider new
    min: 0;
    max: (model at: #durationSeconds);
    value: (model at: #positionSeconds);
    sliderKey: #videoPosition;
    onChange: [ :v | dispatch value: #{ #type -> #videoSeek. #value -> v } ];
    yourself

"update:model:"
#videoPosition -> [ self videoTimes: model position: (msg at: #value) duration: (model at: #durationSeconds) ].
#videoDuration -> [ self videoTimes: model position: (model at: #positionSeconds) duration: (msg at: #value) ].
#videoSeek -> [
    (self videoTimes: model position: (msg at: #value) duration: (model at: #durationSeconds))
        at: #seekTo putImmutable: (msg at: #value)
].
```

## Host / emitter notes

- Live: `LiveVideoControl` reports whole-second position ticks and duration through the native AVPlayer callback; `SeekTo` applies when the value changes. A model-driven Slider value does not echo back through `onChange:`.
- Android: Compose `VideoView` polls position every 500 ms and seeks in `update`.
- iOS: `SsVideoPlayer` periodic time observer and `seek(to:)`.
