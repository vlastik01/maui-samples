# Migration gap — AnimalDetailView

- **Category:** `Other`
- **Source:** `Xaminals/Views/BearDetailPage.xaml:9`
- **Message:** MAUI control <AnimalDetailView> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
- **Status:** Resolved

## Implemented Smalltalk

`XaminalsApp >> animalDetail:` composes the shared detail: hero image, name, location pill, ABOUT card.

```smalltalk
^ ScrollView new
    add: (VerticalStack new
        add: (Image new source: ((item at: #imageUrl) asString); width: 148; height: 148; yourself);
        add: (Label new text: ((item at: #name) asString); fontSize: 32; yourself);
        add: (Label new text: ((item at: #location) asString); yourself);
        add: (Label new text: 'ABOUT'; yourself);
        add: (Label new text: ((item at: #details) asString); yourself);
        yourself);
    yourself
```

## Host / emitter notes

- Remigrate expands the root `AnimalDetailView` ContentView (`ContentViewRoot`).
- The Live hub is `#entryClass -> #XaminalsApp`.
