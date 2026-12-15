# Migration gap — TimePicker

- **Status:** Resolved
- **Category:** `Other`
- **Summary:** First-class `TimePicker` widget (`value:`, `format: 'T'`, `onChange:`) backed by native time pickers on Live, Desktop, Android (`android.app.TimePickerDialog`), and iOS (`SwiftUI.DatePicker`).

## Implemented Smalltalk

```smalltalk
"In init:"
#selectedTime -> '12:00:00 AM'.

"In update:model:"
#setSelectedTime -> [
    model at: #selectedTime putImmutable: ((msg at: #value) asString)
].

"In view:dispatch:"
add: (TimePicker new
    value: (((model at: #selectedTime) == nil) ifTrue: [ '12:00:00 AM' ] ifFalse: [ (model at: #selectedTime) asString ]);
    format: 'T';
    onChange: [ :val | dispatch value: #{ #type -> #setSelectedTime. #value -> val asString } ];
    yourself);
```

## Host / emitter notes

Locked via `BuiltInClassCatalog` (`TimePicker`), `TalkDSLMvuEmitter` (`<TimePicker>`), `BundledResolvedGaps/TimePicker.md`, `HostParityReport` (`TimePickerNativeDialog`), and `MauiBehaviorRemigrateContracts` (`TimePickerUnboundFormat`).
