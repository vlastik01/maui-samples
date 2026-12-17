# Migration gap — Ellipse

- **Category:** `Other`
- **Source:** MAUI `Ellipse` shapes
- **Message:** Hero decorative circles on MainPage.
- **Status:** Resolved — Live hosts `Ellipse`; Shared hub uses `Ellipse` overlays.

## Implemented Smalltalk

```smalltalk
add: (Ellipse new width: 240; height: 240; fill: '#1AFFFFFF'; alignment: #end; verticalAlignment: #start; margin: '0,-110,-80,0'; yourself).
```

## Host / emitter notes

- Live `case "Ellipse"` in MainWindow; remigrate may still emit Card fallback from older gaps — prefer `Ellipse` when host supports it.