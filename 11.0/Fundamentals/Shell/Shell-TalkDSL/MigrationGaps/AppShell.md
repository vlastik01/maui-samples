# Migration gap — AppShell

- **Category:** `Other`
- **Source:** `AppShell.xaml` (`Shell` / `FlyoutItem` routes)
- **Message:** Multi-page Shell navigation is not automatically wired in MVP.
- **Status:** Resolved

## Implemented Smalltalk

Xaminals Live runs `XaminalsApp`: Overlay `Flyout`, hamburger, Domestic top tabs, floating bottom tabs, SearchHandler suggestions, and detail routes.

```smalltalk
#toggleFlyout -> [
    model at: #isFlyoutOpen putImmutable: (((model at: #isFlyoutOpen) == true) ifTrue: [ false ] ifFalse: [ true ])
].
#closeFlyout -> [
    model at: #isFlyoutOpen putImmutable: false
].
#selectFlyoutItem -> [
    | next |
    next := model at: #section putImmutable: (self sectionForFlyout: (msg at: #value) asString).
    next := next at: #isFlyoutOpen putImmutable: false.
    next := next at: #searchQuery putImmutable: ''.
    next := next at: #selected putImmutable: nil.
    next at: #stack putImmutable: #( )
].
```

```smalltalk
^ Flyout new
    isOpen: ((model at: #isFlyoutOpen) == true);
    paneWidth: 320;
    onDismiss: [ dispatch value: #closeFlyout ];
    flyout: (Overlay new
        add: (Image new source: 'flyout_pattern.png'; aspect: #aspectFill; yourself);
        add: (self flyoutPane: model dispatch: dispatch);
        yourself);
    detail: (self detailHost: model dispatch: dispatch);
    yourself
```

## Host / emitter notes

- Live Flyout stays Overlay + light-dismiss.
- Remigrate emits a Shell chrome hub (`ShellChromeHub`) with `Flyout` + `Hamburger`.
- Help opens `https://learn.microsoft.com/dotnet/maui/fundamentals/shell/` via `#openUrl`.
